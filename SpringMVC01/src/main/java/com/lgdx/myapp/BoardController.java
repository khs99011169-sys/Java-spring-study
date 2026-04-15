package com.lgdx.myapp;

import java.util.ArrayList;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;

import com.lgdx.entity.Board;
import com.lgdx.mapper.BoardMapper;

@Controller // 해당 클래스가 Controller로 인식되기 위한 표시
public class BoardController {
	
	@Autowired
	private BoardMapper mapper;  // DI: dependencey injection
	
	@RequestMapping("/boardContent.do")
	public String boardContent(int idx, Model model) {
		System.out.println("boardContent.do 요청함.");
		System.out.println(idx + "번 게시글 요청함.");
		// 문제. idx와 일치하는 게시글 정보 가져오기 (idx, title, content , writer, indate, count)
		Board vo = mapper.boardContent(idx);
		System.out.println(vo.toString());
		model.addAttribute("vo", vo);
		return "boardContent";
		
	}
	
	@RequestMapping("/boardInsert.do")
	public String boardInsert(Board vo) {
		System.out.println("boardInsert.do 요청함.");
		System.out.println(vo.toString());
		mapper.boardInsert(vo);
		// client에게 다시/ boardList.do로 요청하게 하기
		return "redirect:/boardList.do";
	}
	
	
	@RequestMapping("/boardInsertForm.do")
	public String boardInsertForm() {
		System.out.println("boardInsertForm.do 요청함.");
		return "boardInsertForm";
	}
	
	
	
	// URL 구조
	// http://ServerIP:port/application(ContextPath)/요청url
	
	// localhost:8081/myapp/boardList.do 요청 시 boardList.jsp보여주기
	@RequestMapping("/boardList.do")
	public String boardList(Model model) {
		
		System.out.println("boardList.do 요청함.");
		// 게시글 (번호, 제목, 내용, 작성자, 작성일, 조회수)
		
		ArrayList<Board> list = mapper.boardList();
		
		// Model에 ArrayList 저장
		// model.addAttribute("이름", 값);
		model.addAttribute("list", list);
		
		return "boardList";
	}
	

}










