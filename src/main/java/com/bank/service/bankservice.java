package com.bank.service;

import java.time.LocalDate;
import java.time.LocalTime;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.bank.DAO.BankUserDAO;
import com.bank.DTO.BankDetailsDto;
import com.bank.entity.BankUserDetails;
import com.bank.entity.TransactionDetails;

/*It is combination of @Component annotation
 * It is used to specify the class is called as service class which used to
 * data validation,user for writing business logic code
 * It also used to make the class as component class
 * it is used to create the bean of service class
 * it is having class access*/

@Service
public class bankservice  
{
	@Autowired
	
    private BankUserDAO bankUserDAO;
	@Autowired
	private TransactionService service;
	public boolean UserRegistationData(BankDetailsDto dto ) 
	{
		
		String b=dto.getAadharnumber()+"";
		
		
		if( b.length()==12)
		{
			
		
		}
		else
		{
		  throw new bankDetailseException("invalid aadharnumber");
		}
	
	
		if(dto.getEmailid().contains("@gmail.com"))
		{
		
		}
		else
		{
			throw new bankDetailseException("invalid Emailid");
		}

		String c=dto.getMobilenumber()+"";
		if((dto.getMobilenumber()>=6000000000l && dto.getMobilenumber()<=9999999999l))
		{
			
	   }
		 else
		{
			throw new bankDetailseException("invalid mobilnumber");
		}
		BankUserDetails bankUserDetails=new BankUserDetails();
	       bankUserDetails.setName(dto.getName());
	       bankUserDetails.setEmailid(dto.getEmailid());
	       bankUserDetails.setAadharnumber(dto.getAadharnumber());
	       bankUserDetails.setAddress(dto.getAddress());
	       bankUserDetails.setAmount(dto.getAmount());
	       bankUserDetails.setGender(dto.getGender());
	       bankUserDetails.setMobilenumber(dto.getMobilenumber());
	       BankUserDetails userDetails=bankUserDAO.insertBankUserDetails(bankUserDetails);
	       System.out.println("Data base response"+userDetails);
	       if(userDetails.getUserid()>0)
	       {
	    	   return  true;
	       }
	       else
	       {
	    	   throw new  bankDetailseException("server 500  error");
	       }
		
       
	}
	public void emairegis(BankDetailsDto dto)
	{
		
       if(dto.getEmailid().equals("Arun@gmail.com"))
       {
	
       }
      else
       {
	  throw new bankDetailseException("invalid emailid");
	
      }
	}
       public boolean validateid(int userid)
       {
    	   
    	   if(bankUserDAO.selectuserdetailsByUsingId(userid))
    	   {
    		  return true; 
    	   }
    	   else
    	   {
    		   throw new bankDetailseException("invalid id");
    	   }
    	   
       }
       
       public List<BankUserDetails> getalltheuserdetails()
       {
    	   return bankUserDAO.selectalltheuserdetails();
    	   
       }
       
       public boolean deleteUserDetailsbyusingId(int userid)
       {
    	   return bankUserDAO.removeUserDataByUsingId(userid);
       }
       
       public BankUserDetails updateAlltheuserdatabyusingid(int userid)
       {
    	   return bankUserDAO.updateByID(userid);
       }
       
       public BankUserDetails updatebankuserdetailspage( BankDetailsDto bankDetailsDto)
       {
    	   BankUserDetails bankUserDetails=bankUserDAO.updateByID(bankDetailsDto.getUserid());
    	   bankUserDetails.setName(bankDetailsDto.getName());
    	   bankUserDetails.setEmailid(bankDetailsDto.getEmailid());
    	   bankUserDetails.setAddress(bankDetailsDto.getAddress());
    	   bankUserDetails.setGender(bankDetailsDto.getGender());
    	   bankUserDetails.setAmount(bankDetailsDto.getAmount());
    	   bankUserDetails.setMobilenumber(bankDetailsDto.getMobilenumber());
    	   return bankUserDAO.updateTheDetailsOfTheUser(bankUserDetails);
    	   
       }
       
       
       public List<BankUserDetails> filterUserDetailsByUsingName(String name)
       {
    	   return bankUserDAO.getalluserdetailsbyusingname(name);
       }
       
//       public List<BankUserDetails> filteruserdetailsbyusingGender(String gender)
//       {
//    	   return bankUserDAO.getAlltheuserdetailsbuusinggender(gender);
//       }
//       public List<BankUserDetails> filterByUsingEmailid(String emailid)
//       {
//    	  return bankUserDAO.getallBankUSerDetailsByEmailid(emailid);
//       }
       
       public boolean filterByUserDetilsUsingEmailidAndNumber(String emailid,long mobilenumber)
       {
	 
   	   if(bankUserDAO.getAllbankUserDetailsUsingEmailidAndMobilenumber(emailid, mobilenumber)!=null)
    	 
    	 {
    		 return true;
    	 }
    	   else
    	   {
    		   throw new bankDetailseException("invalid mobilnumber or emailid");
    	   }
       }
       
       public boolean debit(double amount,int accountnumber)
       {
    	   
    	  BankUserDetails bankUserDetails= bankUserDAO.getBankUserDetailsByUsingAccountNumber(amount, accountnumber);
    	  double databaseamount=bankUserDetails.getAmount();
    	  if(bankUserDetails!=null)
    	  {
    		
    		  if(amount<=databaseamount)
    		  {
    			  System.out.println(amount);
    			  System.out.println(databaseamount);
    			  double balnceamount=databaseamount-amount;
    			  System.out.println(balnceamount);
    				 bankUserDetails.setAmount(balnceamount);
    				 System.out.println(bankUserDetails.getAmount());
    			 BankUserDetails bankuserdetails=bankUserDAO.updateTheDetailsOfTheUser(bankUserDetails);
    		
    			 if(bankuserdetails.getAmount()==bankuserdetails.getAmount())
    			 
    			 {
    				// System.out.println("updated");
 					TransactionDetails transactionDetails = new TransactionDetails();
 					transactionDetails.setTransactionDate(LocalDate.now());
 					transactionDetails.setTransactionTime(LocalTime.now());
 					transactionDetails.setAccountnumber(bankuserdetails.getAccountnumber());
 					transactionDetails.setTransactionAmount(amount);
 					transactionDetails.setTrasactionType("DEBIT");
 					transactionDetails.setBalance(balnceamount);
 					boolean details = service.saveTransactionDetails(transactionDetails);
 					if (details) {
 						return true;
 					} else {
 						return false;
 					}
 				}
    			 }
    		  else
    		  {
    			 throw new InvalidAmountException("insufficeint balnce"); 
    		  }
    	  }
    	  else
    	  {
    		  
    	  }
		return false;
       }
 
       public boolean credit(double amount,int accountnumber )
       {
    	   
     	  BankUserDetails bankUserDetails= bankUserDAO.getBankUserDetailsByUsingAccountNumber(amount, accountnumber);
     	  double databaseamount=bankUserDetails.getAmount();
     	  if(bankUserDetails!=null)
     	  {
     		
     		  if(amount<=databaseamount)
     		  {
     			  double balnceamount=databaseamount+amount;
     				 bankUserDetails.setAmount(balnceamount);
     			 BankUserDetails bankuserdetails=bankUserDAO.updateTheDetailsOfTheUser(bankUserDetails);
     		
     			 if(bankuserdetails.getAmount()==bankuserdetails.getAmount())
     			 
     			 {
     				// System.out.println("updated");
  					TransactionDetails transactionDetails = new TransactionDetails();
  					transactionDetails.setTransactionDate(LocalDate.now());
  					transactionDetails.setTransactionTime(LocalTime.now());
  					transactionDetails.setAccountnumber(bankuserdetails.getAccountnumber());
  					transactionDetails.setTransactionAmount(amount);
  					transactionDetails.setTrasactionType("CREDIT");
  					transactionDetails.setBalance(balnceamount);
  					boolean details = service.saveTransactionDetails(transactionDetails);
  					if (details) {
  						return true;
  					} else {
  						return false;
  					}
  				}
     			 }
     		  else
     		  {
     			 throw new InvalidAmountException("insufficeint balnce"); 
     		  }
     	  }
     	  else
     	  {
     		  
     	  }
 		return false;
        }
  
       
       
}
       
   



