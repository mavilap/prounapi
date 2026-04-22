--GET
select *  from stores
--POST
begin
    INSERT INTO stores (store_id,store_name,physical_address,latitude,longitude) 
    VALUES (:store_id,:store_name,:physical_address,:latitude,:longitude);
    :forward_location:= :store_id;
    :status_code:=201;
end;

--DELETE
begin
    delete orders  where store_id = :store_id;
   :status_code:=200;
    htp.p('{"status":"success"}');
end;

-- GET
select *  from stores
where store_id = :store_id

--PUT
begin
    update stores set
        store_name = :store_name,
        physical_address = :physical_address,
        latitude = :latitude,
        longitude = :longitude
    where store_id = :store_id;
    :forward_location := :store_id;
    :status_code := 200;
end;
