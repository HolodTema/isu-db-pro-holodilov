do $$
begin
    begin
        create table product_supply_facts(
            id bigint primary key,
            product_id bigint not null,
            unit_id bigint,
            category_id bigint,
            vendor_id bigint,
            amount int not null,
            cost numeric(20, 10) not null,
            time_id int not null
       );

        create sequence seq_product_supply_facts start with 1;
        alter table product_supply_facts
            alter column id set default nextval('seq_product_supply_facts');
    end;

    begin
        alter table product_supply_facts
            add constraint fk_product_id
                foreign key (product_id) references products(id),

            add constraint fk_unit_id
                foreign key (unit_id) references units(id),

            add constraint fk_category_id
                foreign key (category_id) references categories(id),

            add constraint fk_vendor_id
                foreign key (vendor_id) references vendors(id),

            add constraint fk_time_id
                foreign key (time_id) references time(id);
    end;

    begin
        comment on table product_supply_facts is 'Таблица фактов закупки продуктов по временным меткам';
        comment on column product_supply_facts.id is 'Код закупки';
        comment on column product_supply_facts.product_id is 'Код продукта';
        comment on column product_supply_facts.unit_id is 'Код единицы измерения';
        comment on column product_supply_facts.category_id is 'Код категории продуктов';
        comment on column product_supply_facts.vendor_id is 'Код поставщика';
        comment on column product_supply_facts.amount is 'Количество купленных продуктов';
        comment on column product_supply_facts.cost is 'Стоимость закупки продуктов';
        comment on column product_supply_facts.time_id is 'Код временной метки. Начало или конец месяца';
    end;
end $$;

