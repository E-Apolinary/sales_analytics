{% macro to_money(list_price) %}
    CAST({{ list_price }} AS DECIMAL(20, 4))
{% endmacro %}