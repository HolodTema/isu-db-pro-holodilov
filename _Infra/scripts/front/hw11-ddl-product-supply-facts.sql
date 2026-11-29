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
            time_id int not null,

            constraint fk_product_id 
                foreign key (product_id) references products(id),

            constraint fk_unit_id 
                foreign key (unit_id) references units(id),

            constraint fk_category_id
                foreign key (category_id) references categories(id),

            constraint fk_vendor_id
                foreign key (vendor_id) references vendors(id),

            constraint fk_time_id 
                foreign key (time_id) references time(id)
        );

        create sequence seq_product_supply_facts start with 1;
        alter table product_supply_facts
            alter column id set default nextval('seq_product_supply_facts');
    end;

end $$;

