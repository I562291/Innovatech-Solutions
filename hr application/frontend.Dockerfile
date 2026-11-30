FROM nginx:alpine
COPY nginx.conf /etc/nginx/nginx.confs

# front end is eigenlijk gewoon een proxy naar de backend. enige probleem hiermee is dat updates niet meer apart gedaan kunenn worden tussen frontend en backend. verder is er geen verschil.
# de reden dat ik dit zo heb gedaan is omdat ik tijdens het implementeren er achter kwam dat het niet mogelijk is om flask en jinja te verdelen over meerdere containers. dit is mijn oplossing om toch nog te voldoen aan de 3 tier web application