package com.bank.entity;

import java.time.LocalDate;
import java.time.LocalTime;

import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;

@Entity
public class TransactionDetails
{
	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	private int transactionId;
	private LocalDate transactionDate;
	private LocalTime transactionTime;
	private double transactionAmount;
	private String trasactionType;
	private double balance;
	private int accountnumber;
	
	
	
	public TransactionDetails() 
	{
		super();
	}

	public TransactionDetails(int transactionId, LocalDate transactionDate, LocalTime transactionTime,
			double transactionAmount, String trasactionType, double balance,int accountnumber) 
	{
		super();
		this.transactionId = transactionId;
		this.transactionDate = transactionDate;
		this.transactionTime = transactionTime;
		this.transactionAmount = transactionAmount;
		this.trasactionType = trasactionType;
		this.balance = balance;
		this.accountnumber=accountnumber;
		
	}

	public int getTransactionId() {
		return transactionId;
	}

	public void setTransactionId(int transactionId) {
		this.transactionId = transactionId;
	}

	public LocalDate getTransactionDate() {
		return transactionDate;
	}

	public void setTransactionDate(LocalDate transactionDate) {
		this.transactionDate = transactionDate;
	}

	public LocalTime getTransactionTime() {
		return transactionTime;
	}

	public void setTransactionTime(LocalTime transactionTime) {
		this.transactionTime = transactionTime;
	}

	public double getTransactionAmount() {
		return transactionAmount;
	}

	public void setTransactionAmount(double transactionAmount) {
		this.transactionAmount = transactionAmount;
	}

	public String getTrasactionType() {
		return trasactionType;
	}

	public void setTrasactionType(String trasactionType) {
		this.trasactionType = trasactionType;
	}

	public double getBalance() {
		return balance;
	}

	public void setBalance(double balance) {
		this.balance = balance;
	}
	

	public int getAccountnumber() {
		return accountnumber;
	}

	public void setAccountnumber(int accountnumber) {
		this.accountnumber = accountnumber;
	}

	@Override
	public String toString() {
		return "TransactionDetails [transactionId=" + transactionId + ", transactionDate=" + transactionDate
				+ ", transactionTime=" + transactionTime + ", transactionAmount=" + transactionAmount
				+ ", trasactionType=" + trasactionType + ", balance=" + balance + ", accountnumber=" + accountnumber
				+ "]";
	}

	
	
	

}
