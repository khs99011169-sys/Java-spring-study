package com.lgdx.mapper;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.util.ArrayList;

import org.apache.ibatis.annotations.Insert;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Select;

import com.lgdx.entity.Board;
import com.mysql.jdbc.PreparedStatement;

@Mapper
public interface BoardMapper {
	
	//게시글 입력
	@Insert("INSERT INTO BOARD(TITLE, CONTENT, WRITER) VALUES(#{title}, #{content},#{writer})")
	public void boardInsert(Board vo); 
	
	
	// 게시글 전체 조회
	@Select("SELECT * FROM BOARD")
	public ArrayList<Board> boardList();
	
	/*
	 * Board v = new Board();
	 * v.setTitle();
	 * 
	 */
	
	//게시글 상세보기
	@Select("SELECT * FROM BOARD WHERE IDX=#{idx}")
	public Board boardContent(int idx);
	
	
}
















