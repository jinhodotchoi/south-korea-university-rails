# frozen_string_literal: true

puts "Seeding universities..."

universities = [
  # 서울 (Seoul) - 20 universities
  { name: '서울대학교', name_en: 'Seoul National University', region: '서울', address: '서울특별시 관악구 관악로 1', latitude: 37.4591, longitude: 126.9521, website: 'https://www.snu.ac.kr', university_type: '국립', established: 1946, description: '대한민국 최고의 국립대학교' },
  { name: '연세대학교', name_en: 'Yonsei University', region: '서울', address: '서울특별시 서대문구 연세로 50', latitude: 37.5665, longitude: 126.9386, website: 'https://www.yonsei.ac.kr', university_type: '사립', established: 1885, description: '한국의 명문 사립대학교' },
  { name: '고려대학교', name_en: 'Korea University', region: '서울', address: '서울특별시 성북구 안암로 145', latitude: 37.5852, longitude: 127.0256, website: 'https://www.korea.ac.kr', university_type: '사립', established: 1905, description: '자유, 정의, 진리를 교육이념으로 하는 명문대학' },
  { name: '성균관대학교', name_en: 'Sungkyunkwan University', region: '서울', address: '서울특별시 종로구 성균관로 25-2', latitude: 37.5843, longitude: 126.9934, website: 'https://www.skku.edu', university_type: '사립', established: 1398, description: '600년 이상의 역사를 가진 한국 최고의 전통 대학' },
  { name: '한양대학교', name_en: 'Hanyang University', region: '서울', address: '서울특별시 성동구 왕십리로 222', latitude: 37.5558, longitude: 127.0467, website: 'https://www.hanyang.ac.kr', university_type: '사립', established: 1939, description: '실용학문의 선구자' },
  { name: '중앙대학교', name_en: 'Chung-Ang University', region: '서울', address: '서울특별시 동작구 흑석로 84', latitude: 37.5046, longitude: 126.9562, website: 'https://www.cau.ac.kr', university_type: '사립', established: 1918, description: '예술과 공학이 강한 종합대학' },
  { name: '경희대학교', name_en: 'Kyung Hee University', region: '서울', address: '서울특별시 동대문구 경희대로 26', latitude: 37.5959, longitude: 127.0518, website: 'https://www.khu.ac.kr', university_type: '사립', established: 1949, description: '문화세계의 창조를 건학이념으로 하는 대학' },
  { name: '서강대학교', name_en: 'Sogang University', region: '서울', address: '서울특별시 마포구 백범로 35', latitude: 37.5512, longitude: 126.9410, website: 'https://www.sogang.ac.kr', university_type: '사립', established: 1960, description: '예수회 정신을 바탕으로 한 명문 대학' },
  { name: '이화여자대학교', name_en: 'Ewha Womans University', region: '서울', address: '서울특별시 서대문구 이화여대길 52', latitude: 37.5625, longitude: 126.9472, website: 'https://www.ewha.ac.kr', university_type: '사립', established: 1886, description: '한국 최초의 여성 고등교육기관' },
  { name: '홍익대학교', name_en: 'Hongik University', region: '서울', address: '서울특별시 마포구 와우산로 94', latitude: 37.5511, longitude: 126.9250, website: 'https://www.hongik.ac.kr', university_type: '사립', established: 1946, description: '디자인과 예술 분야의 명문대학' },
  { name: '건국대학교', name_en: 'Konkuk University', region: '서울', address: '서울특별시 광진구 능동로 120', latitude: 37.5411, longitude: 127.0788, website: 'https://www.konkuk.ac.kr', university_type: '사립', established: 1946, description: '실학정신을 바탕으로 한 종합대학' },
  { name: '동국대학교', name_en: 'Dongguk University', region: '서울', address: '서울특별시 중구 필동로 1길 30', latitude: 37.5581, longitude: 126.9989, website: 'https://www.dongguk.edu', university_type: '사립', established: 1906, description: '불교 정신을 바탕으로 한 종합대학' },
  { name: '국민대학교', name_en: 'Kookmin University', region: '서울', address: '서울특별시 성북구 정릉로 77', latitude: 37.6113, longitude: 126.9961, website: 'https://www.kookmin.ac.kr', university_type: '사립', established: 1946, description: '자주적 민주 국민 양성을 목표로 하는 대학' },
  { name: '숭실대학교', name_en: 'Soongsil University', region: '서울', address: '서울특별시 동작구 상도로 369', latitude: 37.4964, longitude: 126.9570, website: 'https://www.ssu.ac.kr', university_type: '사립', established: 1897, description: '한국 최초의 근대 대학' },
  { name: '세종대학교', name_en: 'Sejong University', region: '서울', address: '서울특별시 광진구 능동로 209', latitude: 37.5509, longitude: 127.0743, website: 'https://www.sejong.ac.kr', university_type: '사립', established: 1940, description: '창의적 인재 양성을 목표로 하는 대학' },
  { name: '한국외국어대학교', name_en: 'Hankuk University of Foreign Studies', region: '서울', address: '서울특별시 동대문구 이문로 107', latitude: 37.5970, longitude: 127.0588, website: 'https://www.hufs.ac.kr', university_type: '사립', established: 1954, description: '외국어 교육의 명문대학' },
  { name: '서울시립대학교', name_en: 'University of Seoul', region: '서울', address: '서울특별시 동대문구 서울시립대로 163', latitude: 37.5836, longitude: 127.0578, website: 'https://www.uos.ac.kr', university_type: '공립', established: 1918, description: '서울시가 설립한 공립대학' },
  { name: '가톨릭대학교', name_en: 'The Catholic University of Korea', region: '서울', address: '서울특별시 서초구 반포대로 222', latitude: 37.5006, longitude: 127.0042, website: 'https://www.catholic.ac.kr', university_type: '사립', established: 1855, description: '가톨릭 정신을 바탕으로 한 종합대학' },
  { name: '서울과학기술대학교', name_en: 'Seoul National University of Science and Technology', region: '서울', address: '서울특별시 노원구 공릉로 232', latitude: 37.6315, longitude: 127.0775, website: 'https://www.seoultech.ac.kr', university_type: '국립', established: 1910, description: '공학 중심의 국립대학' },
  { name: '숙명여자대학교', name_en: "Sookmyung Women's University", region: '서울', address: '서울특별시 용산구 청파로47길 100', latitude: 37.5453, longitude: 126.9648, website: 'https://www.sookmyung.ac.kr', university_type: '사립', established: 1906, description: '한국의 대표적인 여자대학교' },

  # 경기 (Gyeonggi) - 5 universities
  { name: '아주대학교', name_en: 'Ajou University', region: '경기', address: '경기도 수원시 영통구 월드컵로 206', latitude: 37.2824, longitude: 127.0440, website: 'https://www.ajou.ac.kr', university_type: '사립', established: 1973, description: '산학협력 선도대학' },
  { name: '경기대학교', name_en: 'Kyonggi University', region: '경기', address: '경기도 수원시 영통구 광교산로 154-42', latitude: 37.3007, longitude: 127.0348, website: 'https://www.kyonggi.ac.kr', university_type: '사립', established: 1947, description: '창의와 나눔을 실천하는 대학' },
  { name: '단국대학교', name_en: 'Dankook University', region: '경기', address: '경기도 용인시 수지구 죽전로 152', latitude: 37.3227, longitude: 127.1260, website: 'https://www.dankook.ac.kr', university_type: '사립', established: 1947, description: '민족정신을 계승하는 대학' },
  { name: '가천대학교', name_en: 'Gachon University', region: '경기', address: '경기도 성남시 수정구 성남대로 1342', latitude: 37.4503, longitude: 127.1282, website: 'https://www.gachon.ac.kr', university_type: '사립', established: 1939, description: '가천의 인재를 양성하는 대학' },
  { name: '한국항공대학교', name_en: 'Korea Aerospace University', region: '경기', address: '경기도 고양시 덕양구 항공대학로 76', latitude: 37.5985, longitude: 126.8657, website: 'https://www.kau.ac.kr', university_type: '사립', established: 1952, description: '항공우주 분야 특성화 대학' },

  # 부산 (Busan) - 4 universities
  { name: '부산대학교', name_en: 'Pusan National University', region: '부산', address: '부산광역시 금정구 부산대학로 63번길 2', latitude: 35.2332, longitude: 129.0811, website: 'https://www.pusan.ac.kr', university_type: '국립', established: 1946, description: '지역 거점 국립대학' },
  { name: '동아대학교', name_en: 'Dong-A University', region: '부산', address: '부산광역시 서구 구덕로 225', latitude: 35.1038, longitude: 129.0282, website: 'https://www.dau.ac.kr', university_type: '사립', established: 1946, description: '부산의 사학 명문' },
  { name: '부경대학교', name_en: 'Pukyong National University', region: '부산', address: '부산광역시 남구 용소로 45', latitude: 35.1332, longitude: 129.1025, website: 'https://www.pknu.ac.kr', university_type: '국립', established: 1996, description: '수산·해양 특성화 국립대학' },
  { name: '한국해양대학교', name_en: 'Korea Maritime and Ocean University', region: '부산', address: '부산광역시 영도구 해양로 727', latitude: 35.0759, longitude: 129.0854, website: 'https://www.kmou.ac.kr', university_type: '국립', established: 1945, description: '해양 분야 특성화 국립대학' },

  # 대구 (Daegu) - 2 universities
  { name: '경북대학교', name_en: 'Kyungpook National University', region: '대구', address: '대구광역시 북구 대학로 80', latitude: 35.8890, longitude: 128.6111, website: 'https://www.knu.ac.kr', university_type: '국립', established: 1946, description: '영남권 거점 국립대학' },
  { name: '계명대학교', name_en: 'Keimyung University', region: '대구', address: '대구광역시 달서구 달구벌대로 1095', latitude: 35.8554, longitude: 128.4892, website: 'https://www.kmu.ac.kr', university_type: '사립', established: 1954, description: '기독교 정신의 명문대학' },

  # 대전 (Daejeon) - 2 universities
  { name: '한국과학기술원', name_en: 'Korea Advanced Institute of Science and Technology', region: '대전', address: '대전광역시 유성구 대학로 291', latitude: 36.3735, longitude: 127.3644, website: 'https://www.kaist.ac.kr', university_type: '국립', established: 1971, description: '한국 최고의 과학기술 특성화 대학' },
  { name: '충남대학교', name_en: 'Chungnam National University', region: '대전', address: '대전광역시 유성구 대학로 99', latitude: 36.3665, longitude: 127.3445, website: 'https://www.cnu.ac.kr', university_type: '국립', established: 1952, description: '충청권 거점 국립대학' },

  # 광주 (Gwangju) - 2 universities
  { name: '전남대학교', name_en: 'Chonnam National University', region: '광주', address: '광주광역시 북구 용봉로 77', latitude: 35.1758, longitude: 126.9075, website: 'https://www.jnu.ac.kr', university_type: '국립', established: 1952, description: '호남권 거점 국립대학' },
  { name: '광주과학기술원', name_en: 'Gwangju Institute of Science and Technology', region: '광주', address: '광주광역시 북구 첨단과기로 123', latitude: 35.2285, longitude: 126.8403, website: 'https://www.gist.ac.kr', university_type: '국립', established: 1993, description: '과학기술 특성화 연구중심대학' },

  # 울산 (Ulsan) - 2 universities
  { name: '울산과학기술원', name_en: 'Ulsan National Institute of Science and Technology', region: '울산', address: '울산광역시 울주군 언양읍 유니스트길 50', latitude: 35.5658, longitude: 129.1861, website: 'https://www.unist.ac.kr', university_type: '국립', established: 2009, description: '과학기술 특성화 연구중심대학' },
  { name: '울산대학교', name_en: 'University of Ulsan', region: '울산', address: '울산광역시 남구 대학로 93', latitude: 35.5422, longitude: 129.2602, website: 'https://www.ulsan.ac.kr', university_type: '사립', established: 1970, description: '산학협력 선도대학' },

  # 인천 (Incheon) - 2 universities
  { name: '인하대학교', name_en: 'Inha University', region: '인천', address: '인천광역시 미추홀구 인하로 100', latitude: 37.4507, longitude: 126.6571, website: 'https://www.inha.ac.kr', university_type: '사립', established: 1954, description: '산학협력 명문대학' },
  { name: '인천대학교', name_en: 'Incheon National University', region: '인천', address: '인천광역시 연수구 아카데미로 119', latitude: 37.3753, longitude: 126.6324, website: 'https://www.inu.ac.kr', university_type: '국립', established: 1979, description: '인천의 국립대학' },

  # 세종 (Sejong) - 1 university
  { name: '고려대학교 세종캠퍼스', name_en: 'Korea University Sejong Campus', region: '세종', address: '세종특별자치시 세종로 2511', latitude: 36.6103, longitude: 127.2868, website: 'https://www.korea.ac.kr', university_type: '사립', established: 1979, description: '고려대학교 제2캠퍼스' },

  # 강원 (Gangwon) - 1 university
  { name: '강원대학교', name_en: 'Kangwon National University', region: '강원', address: '강원도 춘천시 강원대학길 1', latitude: 37.8686, longitude: 127.7420, website: 'https://www.kangwon.ac.kr', university_type: '국립', established: 1947, description: '강원권 거점 국립대학' },

  # 충북 (Chungbuk) - 2 universities
  { name: '충북대학교', name_en: 'Chungbuk National University', region: '충북', address: '충청북도 청주시 서원구 충대로 1', latitude: 36.6279, longitude: 127.4570, website: 'https://www.chungbuk.ac.kr', university_type: '국립', established: 1951, description: '충북권 거점 국립대학' },
  { name: '한국교원대학교', name_en: 'Korea National University of Education', region: '충북', address: '충청북도 청주시 흥덕구 강내면 태성탑연로 250', latitude: 36.6279, longitude: 127.2873, website: 'https://www.knue.ac.kr', university_type: '국립', established: 1984, description: '교원 양성 국립대학' },

  # 충남 (Chungnam) - 2 universities
  { name: '공주대학교', name_en: 'Kongju National University', region: '충남', address: '충청남도 공주시 공주대학로 56', latitude: 36.4729, longitude: 127.1367, website: 'https://www.kongju.ac.kr', university_type: '국립', established: 1948, description: '충남권 국립대학' },
  { name: '한국전통문화대학교', name_en: 'Korea National University of Cultural Heritage', region: '충남', address: '충청남도 부여군 규암면 백제문로 367', latitude: 36.2815, longitude: 126.8953, website: 'https://www.nuch.ac.kr', university_type: '국립', established: 2000, description: '전통문화 계승 국립대학' },

  # 전북 (Jeonbuk) - 1 university
  { name: '전북대학교', name_en: 'Jeonbuk National University', region: '전북', address: '전라북도 전주시 덕진구 백제대로 567', latitude: 35.8469, longitude: 127.1289, website: 'https://www.jbnu.ac.kr', university_type: '국립', established: 1947, description: '전북권 거점 국립대학' },

  # 전남 (Jeonnam) - 2 universities
  { name: '목포대학교', name_en: 'Mokpo National University', region: '전남', address: '전라남도 무안군 청계면 영산로 1666', latitude: 34.9142, longitude: 126.4370, website: 'https://www.mokpo.ac.kr', university_type: '국립', established: 1946, description: '서남권 거점 국립대학' },
  { name: '순천대학교', name_en: 'Sunchon National University', region: '전남', address: '전라남도 순천시 중앙로 255', latitude: 34.9517, longitude: 127.4885, website: 'https://www.scnu.ac.kr', university_type: '국립', established: 1935, description: '농업과 해양 특성화 국립대학' },

  # 경북 (Gyeongbuk) - 2 universities
  { name: '포항공과대학교', name_en: 'Pohang University of Science and Technology', region: '경북', address: '경상북도 포항시 남구 청암로 77', latitude: 36.0142, longitude: 129.3254, website: 'https://www.postech.ac.kr', university_type: '사립', established: 1986, description: '한국 최고의 이공계 연구중심대학' },
  { name: '영남대학교', name_en: 'Yeungnam University', region: '경북', address: '경상북도 경산시 대학로 280', latitude: 35.8364, longitude: 128.7568, website: 'https://www.yu.ac.kr', university_type: '사립', established: 1947, description: '영남권 사학 명문' },

  # 경남 (Gyeongnam) - 2 universities
  { name: '경상국립대학교', name_en: 'Gyeongsang National University', region: '경남', address: '경상남도 진주시 진주대로 501', latitude: 35.1548, longitude: 128.0972, website: 'https://www.gnu.ac.kr', university_type: '국립', established: 1948, description: '경남권 거점 국립대학' },
  { name: '창원대학교', name_en: 'Changwon National University', region: '경남', address: '경상남도 창원시 의창구 창원대학로 20', latitude: 35.2454, longitude: 128.6956, website: 'https://www.changwon.ac.kr', university_type: '국립', established: 1969, description: '공업도시 창원의 국립대학' },

  # 제주 (Jeju) - 1 university
  { name: '제주대학교', name_en: 'Jeju National University', region: '제주', address: '제주특별자치도 제주시 제주대학로 102', latitude: 33.4566, longitude: 126.5610, website: 'https://www.jejunu.ac.kr', university_type: '국립', established: 1952, description: '제주권 국립대학' }
]

universities.each do |uni|
  University.find_or_create_by!(name: uni[:name]) do |u|
    u.name_en = uni[:name_en]
    u.region = uni[:region]
    u.address = uni[:address]
    u.latitude = uni[:latitude]
    u.longitude = uni[:longitude]
    u.website = uni[:website]
    u.university_type = uni[:university_type]
    u.established = uni[:established]
    u.description = uni[:description]
  end
  print "."
end

puts "\nSeeded #{University.count} universities!"
