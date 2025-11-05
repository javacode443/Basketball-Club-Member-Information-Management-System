	import {
		createRouter,
		createWebHashHistory
	} from 'vue-router'
	import lanqiukecheng from '@/views/lanqiukecheng/list'
	import peixunjihua from '@/views/peixunjihua/list'
	import yuyuejiaolian from '@/views/yuyuejiaolian/list'
	import jiaolian from '@/views/jiaolian/list'
	import huiyuan from '@/views/huiyuan/list'
	import huiyuanyuyue from '@/views/huiyuanyuyue/list'
	import xunliankecheng from '@/views/xunliankecheng/list'
	import changdixinxi from '@/views/changdixinxi/list'
	import yonghuyuyue from '@/views/yonghuyuyue/list'
	import yonghu from '@/views/yonghu/list'
	import kechengyuyue from '@/views/kechengyuyue/list'
	import kechenggoumai from '@/views/kechenggoumai/list'
	import jiaolianyuyue from '@/views/jiaolianyuyue/list'
	import yonghuRegister from '@/views/yonghu/register'
	import yonghuCenter from '@/views/yonghu/center'
	import huiyuanRegister from '@/views/huiyuan/register'
	import huiyuanCenter from '@/views/huiyuan/center'
	import jiaolianCenter from '@/views/jiaolian/center'

export const routes = [{
		path: '/login',
		name: 'login',
		component: () => import('../views/login.vue')
	},{
		path: '/',
		name: '首页',
		component: () => import('../views/index'),
		children: [{
			path: '/',
			name: '首页',
			component: () => import('../views/HomeView.vue'),
			meta: {
				affix: true
			}
		}, {
			path: '/updatepassword',
			name: '修改密码',
			component: () => import('../views/updatepassword.vue')
		}
		
		,{
			path: '/yonghuCenter',
			name: '用户个人中心',
			component: yonghuCenter
		}
		,{
			path: '/huiyuanCenter',
			name: '会员个人中心',
			component: huiyuanCenter
		}
		,{
			path: '/jiaolianCenter',
			name: '教练个人中心',
			component: jiaolianCenter
		}
		,{
			path: '/lanqiukecheng',
			name: '篮球课程',
			component: lanqiukecheng
		}
		,{
			path: '/peixunjihua',
			name: '培训计划',
			component: peixunjihua
		}
		,{
			path: '/yuyuejiaolian',
			name: '预约教练',
			component: yuyuejiaolian
		}
		,{
			path: '/jiaolian',
			name: '教练',
			component: jiaolian
		}
		,{
			path: '/huiyuan',
			name: '会员',
			component: huiyuan
		}
		,{
			path: '/huiyuanyuyue',
			name: '会员预约',
			component: huiyuanyuyue
		}
		,{
			path: '/xunliankecheng',
			name: '训练课程',
			component: xunliankecheng
		}
		,{
			path: '/changdixinxi',
			name: '场地信息',
			component: changdixinxi
		}
		,{
			path: '/yonghuyuyue',
			name: '用户预约',
			component: yonghuyuyue
		}
		,{
			path: '/yonghu',
			name: '用户',
			component: yonghu
		}
		,{
			path: '/kechengyuyue',
			name: '课程预约',
			component: kechengyuyue
		}
		,{
			path: '/kechenggoumai',
			name: '课程购买',
			component: kechenggoumai
		}
		,{
			path: '/jiaolianyuyue',
			name: '教练预约',
			component: jiaolianyuyue
		}
		]
	},
	{
		path: '/yonghuRegister',
		name: '用户注册',
		component: yonghuRegister
	},
	{
		path: '/huiyuanRegister',
		name: '会员注册',
		component: huiyuanRegister
	},
]

const router = createRouter({
	history: createWebHashHistory(process.env.BASE_URL),
	routes
})

export default router
