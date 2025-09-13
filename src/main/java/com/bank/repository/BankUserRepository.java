package com.bank.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;

import com.bank.entity.BankUserDetails;

public interface BankUserRepository extends JpaRepository<BankUserDetails, Integer>
{

   List<BankUserDetails>findByName(String name);
   List<BankUserDetails>findByNameOrGender(String name,String gender);
   List<BankUserDetails>findByNameOrGenderOrEmailid(String name,String gender,String emailid);
   List<BankUserDetails>findByEmailidAndMobilenumber(String emailid,long mobilenumber);
   BankUserDetails findByAccountnumber(int accountnumber);
  
  
   
}
