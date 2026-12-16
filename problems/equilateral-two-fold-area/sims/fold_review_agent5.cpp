// Independent exact two-fold certificate, Agent 5. C++17 + GMP.
// This implementation uses convex inclusion-exclusion and exact polygon clipping
// at vertex/edge contact offsets, not the author's slab/truncated-power sweep.
#include <gmpxx.h>
#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <map>
#include <vector>
using Q=mpq_class;
Q rat(long a,long b=1){Q z(a,b);z.canonicalize();return z;}
Q lo(Q a,Q b){return a<b?a:b;} Q hi(Q a,Q b){return a>b?a:b;}
struct I{Q l,h;I(long x=0):l(x),h(x){} I(Q x):l(x),h(x){} I(Q a,Q b):l(a),h(b){assert(a<=b);}};
I operator+(I x,I y){return I(Q(x.l+y.l),Q(x.h+y.h));}
I operator-(I x){return I(Q(-x.h),Q(-x.l));}
I operator-(I x,I y){return x+(-y);}
I operator*(I x,I y){std::array<Q,4> z={Q(x.l*y.l),Q(x.l*y.h),Q(x.h*y.l),Q(x.h*y.h)};return I(*std::min_element(z.begin(),z.end()),*std::max_element(z.begin(),z.end()));}
I operator/(I x,I y){assert(y.l>0||y.h<0);return x*I(Q(1/y.h),Q(1/y.l));}
I sq(I x){Q a=x.l*x.l,b=x.h*x.h;return I(x.l<=0&&x.h>=0?Q(0):lo(a,b),hi(a,b));}
using Form=std::array<I,3>; // constant, u, v
Form operator+(Form x,Form y){for(int i=0;i<3;i++)x[i]=x[i]+y[i];return x;}
Form operator-(Form x,Form y){for(int i=0;i<3;i++)x[i]=x[i]-y[i];return x;}
Form operator*(I x,Form y){for(auto &z:y)z=x*z;return y;}
struct Pt{Q x,y;bool operator==(const Pt&z)const{return x==z.x&&y==z.y;}};
using P=std::vector<Pt>;
Q area(const P&p){Q z=0;for(size_t i=0;i<p.size();i++){const auto&a=p[i];const auto&b=p[(i+1)%p.size()];z+=a.x*b.y-a.y*b.x;}assert(z>=0);return z/2;}
void clip(P&p,Q a,Q b,Q c){ // a*x+b*y+c>=0
 if(p.empty())return;P n;Pt s=p.back();Q fs=a*s.x+b*s.y+c;
 auto push=[&](Pt t){if(n.empty()||!(t==n.back()))n.push_back(t);};
 for(auto t:p){Q ft=a*t.x+b*t.y+c;if(fs*ft<0){Q k=fs/(fs-ft);push({Q(s.x+k*(t.x-s.x)),Q(s.y+k*(t.y-s.y))});}if(ft>=0)push(t);s=t;fs=ft;}
 if(n.size()>1&&n.front()==n.back())n.pop_back();p=std::move(n);
}
void robust(P&p,Form f){for(Q a:{f[1].l,f[1].h})for(Q b:{f[2].l,f[2].h})clip(p,a,b,f[0].l);}
P intersect(P p,const P&q){if(area(p)==0||area(q)==0)return {};for(size_t i=0;i<q.size()&&!p.empty();i++){const auto&s=q[i];const auto&t=q[(i+1)%q.size()];Q a=s.y-t.y,b=t.x-s.x;clip(p,a,b,Q(-a*s.x-b*s.y));}return p;}
P reflection(P p,Q w){for(auto &v:p)v.y=w-v.y;std::reverse(p.begin(),p.end());return p;}
std::array<P,2> core(std::array<I,3>box,bool vertical,Q&det){auto [a,b,c]=box;I D=vertical?I(1)+I(3)*sq(c):I(1)+sq(c)/I(3);det=D.h;
 Form x=vertical?Form{0,c/D,I(1)/D}:Form{0,I(1)/D,-c/I(3)/D};
 Form y=vertical?Form{0,I(1)/D,-I(3)*c/D}:Form{0,c/D,I(1)/D};
 Form offset={b,0,0},one={1,0,0};Form f=y-a*x-offset;I den=I(3)+sq(a);
 // Expanded reflection entries avoid repeated dependence on f in interval products.
 Form X=((I(3)-sq(a))/den)*x+(I(2)*a/den)*y-Form{I(2)*a*b/den,0,0};
 Form Y=(I(6)*a/den)*x+((sq(a)-I(3))/den)*y+Form{I(6)*b/den,0,0};
 P p={{-5,-5},{5,-5},{5,5},{-5,5}},q=p;
 robust(p,f);robust(p,x-y);robust(p,x+y);robust(p,one-x);
 robust(q,f);robust(q,X-Y);robust(q,X+Y);robust(q,one-X);
 return {p,q};
}
struct Poly{Q a=0,b=0,c=0;Q at(Q x)const{return (a*x+b)*x+c;}void add(const Poly&p,int s=1){a+=s*p.a;b+=s*p.b;c+=s*p.c;}};
using Events=std::map<Q,Poly>;
// Contacts: P vertex and vertically reflected Q edge (or vice versa).
void contacts(const P&p,const P&q,std::vector<Q>&ts){for(const auto&v:p)for(size_t j=0;j<q.size();j++){const auto&s=q[j];const auto&t=q[(j+1)%q.size()];if(v.x<lo(s.x,t.x)||v.x>hi(s.x,t.x))continue;if(s.x==t.x){ts.push_back(v.y+s.y);ts.push_back(v.y+t.y);}else ts.push_back(Q(v.y+s.y+(v.x-s.x)*(t.y-s.y)/(t.x-s.x)));}}
void pair_events(const P&p,const P&q,int sign,Events&ev){if(area(p)==0||area(q)==0)return;std::vector<Q> ts;contacts(p,q,ts);contacts(q,p,ts);if(ts.empty())return;std::sort(ts.begin(),ts.end());ts.erase(std::unique(ts.begin(),ts.end()),ts.end());
 auto f=[&](Q w){return area(intersect(p,reflection(q,w)));};Q y0=f(ts.front());assert(y0==0);
 for(size_t i=1;i<ts.size();i++){Q l=ts[i-1],r=ts[i],w=r-l,y1=f(r),ym=f((l+r)/2);Q A=2*(y0+y1-2*ym)/(w*w);Q B=(y1-y0)/w-A*w;Poly g{A,Q(B-2*l*A),Q(y0-l*B+l*l*A)};ev[l].add(g,sign);ev[r].add(g,-sign);y0=y1;}assert(y0==0);
}
Q maximize(Poly p,Q l,Q r){if(l>r)return 0;Q m=hi(p.at(l),p.at(r));if(p.a<0){Q t=-p.b/(2*p.a);if(l<t&&t<r)m=hi(m,p.at(t));}return m;}
Q fold_lower(std::array<P,2>pp,bool local,Q rho){P p=pp[0],q=pp[1],j=intersect(p,q);Q U=area(p)+area(q)-area(j);Events ev;
 pair_events(p,p,1,ev);pair_events(q,q,1,ev);pair_events(j,j,1,ev);pair_events(p,q,2,ev);pair_events(p,j,-2,ev);pair_events(q,j,-2,ev);
 Q m=0;Poly cur;for(auto it=ev.begin();it!=ev.end();++it){cur.add(it->second);auto nt=std::next(it);if(nt==ev.end())break;Q l=it->first,r=nt->first;if(local){m=hi(m,maximize(cur,l,lo(r,-2*rho)));m=hi(m,maximize(cur,hi(l,2*rho),r));}else m=hi(m,maximize(cur,l,r));}assert(cur.a==0&&cur.b==0&&cur.c==0);assert(m>=0&&m<=U);return U-m/2;
}
bool geK(Q z){return z>=2||(2-z)*(2-z)<=3;}
bool geR(Q z){return z+3>=0&&(z+3)*(z+3)>=12;}
bool leR(Q z){return z+3<=0||(z+3)*(z+3)<=12;}
struct Box{std::array<I,3> x;int depth=0;};
int main(int argc,char**argv){bool vertical=argc>1&&std::string(argv[1])=="1";Q rho=rat(1,131072);long cap=argc>2?std::stol(argv[2]):20000;std::vector<Box>todo{{{I(Q(0),rat(2,25)),I(rat(-2,25),rat(1,25)),I(-1,1)},0}};std::string mode=argc>3?argv[3]:"full";if(mode=="single"){todo[0].x[0]=I(0);todo[0].x[1]=I(0);}else if(mode=="crossing"){todo[0].x[1].h=0;}else assert(mode=="full");long nodes=0,leaves=0,locals=0,analytic=0;int depth=0;
 while(!todo.empty()){if(++nodes>cap){std::cerr<<"INCOMPLETE\n";return 2;}Box z=todo.back();todo.pop_back();depth=std::max(depth,z.depth);auto [a,b,c]=z.x;
 if(mode=="crossing"){
  if(b.h<=-a.h||b.l>=0){leaves++;analytic++;continue;}
  if(a.l>0){Q delta=a.l*(3-a.l)/(3*(1+a.l))+(3+a.l*a.l)*sq(I(2)*a+I(3)*b).l/(6*a.h*(3-a.l)*(1+a.h));Q w=7-delta;if(w<=0||w*w<48){leaves++;analytic++;continue;}}
 }
 bool local=!vertical&&a.h<=rho&&b.l>=-rho&&b.h<=rho&&geR(c.l+rho)&&leR(c.h-rho);Q D;auto pp=core(z.x,vertical,D);Q lower=fold_lower(pp,local,rho)/D;if(geK(lower)){leaves++;locals+=local;continue;}
  std::array<Q,3> weights={rat(3,2),Q(2),rat(6,5)};int k=0;Q widest=0;for(int i=0;i<3;i++){Q w=weights[i]*(z.x[i].h-z.x[i].l);if(w>widest){widest=w;k=i;}}assert(widest>0);Q mid=(z.x[k].l+z.x[k].h)/2;Box right=z;z.x[k].h=mid;right.x[k].l=mid;z.depth++;right.depth++;todo.push_back(right);todo.push_back(z);
  if(nodes%1000==0)std::cerr<<nodes<<" nodes, "<<todo.size()<<" pending\n";
 }
 assert(2*leaves==nodes+1);std::cout<<"PASS vertical="<<vertical<<" nodes="<<nodes<<" leaves="<<leaves<<" local="<<locals<<" depth="<<depth<<" analytic="<<analytic<<" mode="<<mode<<"\n";
}
