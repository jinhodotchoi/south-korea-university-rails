# frozen_string_literal: true

KOREA_REGIONS = [
  { code: 'seoul', name: '서울', color: '#6366f1' },
  { code: 'busan', name: '부산', color: '#06b6d4' },
  { code: 'daegu', name: '대구', color: '#f59e0b' },
  { code: 'incheon', name: '인천', color: '#8b5cf6' },
  { code: 'gwangju', name: '광주', color: '#10b981' },
  { code: 'daejeon', name: '대전', color: '#ef4444' },
  { code: 'ulsan', name: '울산', color: '#ec4899' },
  { code: 'sejong', name: '세종', color: '#14b8a6' },
  { code: 'gyeonggi', name: '경기', color: '#a855f7' },
  { code: 'gangwon', name: '강원', color: '#22c55e' },
  { code: 'chungbuk', name: '충북', color: '#eab308' },
  { code: 'chungnam', name: '충남', color: '#f97316' },
  { code: 'jeonbuk', name: '전북', color: '#84cc16' },
  { code: 'jeonnam', name: '전남', color: '#06b6d4' },
  { code: 'gyeongbuk', name: '경북', color: '#f43f5e' },
  { code: 'gyeongnam', name: '경남', color: '#0ea5e9' },
  { code: 'jeju', name: '제주', color: '#d946ef' }
].freeze

REGION_CODES = KOREA_REGIONS.to_h { |r| [r[:code], r[:name]] }.freeze
REGION_NAMES = REGION_CODES.invert.freeze
REGION_COLORS = KOREA_REGIONS.to_h { |r| [r[:code], r[:color]] }.freeze
