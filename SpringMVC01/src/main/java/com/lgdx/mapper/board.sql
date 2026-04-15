/* 게시판 테이블 생성 */
CREATE TABLE BOARD(
	IDX INT NOT NULL AUTO_INCREMENT,
	TITLE VARCHAR(1000) NOT NULL,
	CONTENT VARCHAR(2000) NOT NULL,
	WRITER VARCHAR(100) NOT NULL,
	INDATE DATETIME DEFAULT NOW(),
	COUNT INT DEFAULT 0,
	PRIMARY KEY(IDX)
);

/* 게시글 입력 */
INSERT INTO BOARD(TITLE, CONTENT, WRITER) VALUES
("오늘 점심 뭐먹을래 애들앙?", "쉑쉑버거 먹자", "강현석"),
("오늘은 즐거운 화요일입니다.", "내일은 수요일입니다.", "박병관"),
("김미김미김미김미김미김미", "사랑을 텔미텔미텔미텔미", "김미희"),
("할머니가 제일 좋아하는 배는?", "할배", "고채린"),
("칠판이 웃으면?", "킥보드", "김원탁");

COMMIT;

SELECT * FROM BOARD;

/* 문제.작성자가 박병관인 게시글을 삭제하시오 */
DELETE FROM BOARD WHERE WRITER = '박병관';

/* 문제.작성자가 김미희인 게시글 제목을 '점심 곧 먹습니다'로 바꿔주세요 */
UPDATE BOARD
SET TITLE = '점심 곧 먹습니다', CONTENT = '와 신난다!'
WHERE WRITER = '김미희';

/* 1번게시글 조회수를 현재 조회수 대비 1 올려주세요 */
UPDATE BOARD SET COUNT = COUNT + 1 WHERE IDX = 1;


















