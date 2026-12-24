do $$
begin
    begin
        create table staff_facts(
            id bigint primary key,
            staff_id bigint not null,
            amount_hours numeric(20, 2) not null,
            salary numeric(20, 10) not null,
            time_id int not null
       );

        create sequence seq_staff_facts start with 1;
        alter table staff_facts
            alter column id set default nextval('seq_staff_facts');
    end;

    begin
        alter table staff_facts
            add constraint fk_staff_id
                foreign key (staff_id) references staff(id),
            add constraint fk_time_id
                foreign key (time_id) references time(id);
    end;

    begin
        comment on table staff_facts is 'Таблица фактов о персонале. Отработанные сотрудником часы и его зарплата';
        comment on column staff_facts.id is 'Код факта о сотруднике';
        comment on column staff_facts.staff_id is 'Код сотрудника';
        comment on column staff_facts.amount_hours is 'Количество отработанных часов. Может быть дробным';
        comment on column staff_facts.salary is 'Зарплата';
        comment on column product_supply_facts.time_id is 'Код временной метки. Начало или конец месяца';
    end;
end $$;

