package com.bank.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.bank.DAO.TransactionDAO;
import com.bank.entity.TransactionDetails;

@Service
public class TransactionService
{
	@Autowired
    TransactionDAO transactionDAO;
	public boolean saveTransactionDetails(TransactionDetails transactionDetails)
	{
		TransactionDetails details=transactionDAO.insertTransactionDetails(transactionDetails);
		if(details.getTransactionId()!=0)
		{
			return true;
		}
		return false;
	}
	

}
