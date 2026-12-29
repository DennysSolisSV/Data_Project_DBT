{% test greater_than(model, column_name, value=0) %}

select *
from {{ model }}
where {{ column_name }} <= {{ value }}

{% endtest %}