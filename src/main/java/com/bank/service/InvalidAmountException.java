package com.bank.service;

public class InvalidAmountException extends RuntimeException
{

	private String msg;


	public InvalidAmountException(String msg)
	{
		super();
		this.msg = msg;
	}
	public InvalidAmountException()
	{
		
	}

	public String getMsg() {
		return msg;
	}

	public void setMsg(String msg) {
		this.msg = msg;
	}

	@Override
	public String toString() {
		return "InvalidAmountException [msg=" + msg + "]";
	}
	
	
	
}
