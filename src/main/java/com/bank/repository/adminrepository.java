package com.bank.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.bank.entity.AdminDetails;

public interface adminrepository  extends JpaRepository<AdminDetails,Integer>
{

}
