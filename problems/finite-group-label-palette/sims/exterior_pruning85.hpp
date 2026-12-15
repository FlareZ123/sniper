#pragma once
#include <array>
#include <vector>
#include <cstdint>
#include <algorithm>
#include <map>
#include <set>
#include <tuple>
#include <stdexcept>
#include <iostream>

namespace ep85 {
using U=uint16_t;
using Mask=std::array<U,16>;
using RowPair=std::array<U,2>;
struct K {int p,q,m,n,c,d,g,k,a,b,f;};
inline K decode(int z){return {z&1,z>>1&1,z>>2&1,z>>3&1,z>>4&1,z>>5&1,z>>6&1,z>>7&3,z>>9&1,z>>10&1,z>>11&1};}
inline int mod4(int x){return x&3;}
inline bool sub(const Mask&a,const Mask&b){for(int i=0;i<16;++i)if(a[i]&~b[i])return false;return true;}
inline bool sub(const RowPair&a,const RowPair&b){return !(a[0]&~b[0])&&!(a[1]&~b[1]);}
inline bool hit(const Mask&a,const Mask&b){for(int i=0;i<16;++i)if(a[i]&b[i])return true;return false;}
inline int pop(const Mask&a){int n=0;for(U x:a)n+=__builtin_popcount(x);return n;}
inline U interval(int p){return p?3:14;} // I(1)={0,1}; I(2)={1,2,3}
inline U rectangle(int p,int q,int gamma){U out=0;for(int x=0;x<4;++x)if(interval(p)>>x&1)for(int y=0;y<4;++y)if((interval(q)>>y&1)&&((x+y)&1)==gamma)out|=1u<<(4*x+y);return out;}
inline U sumrow(U a,U b,int cx,int cy){U out=0;for(int i=0;i<16;++i)if(a>>i&1)for(int j=0;j<16;++j)if(b>>j&1)out|=1u<<(4*((i/4+j/4+cx)&3)+((i%4+j%4+cy)&3));return out;}
struct Base {int p,q,k,b;RowPair rows;};
inline int id(const Base&x){return x.p+2*x.q+4*x.k+16*x.b;}
inline Base join(const Base&A,const Base&B,int modk){return {A.p^B.p,A.q^B.q,(A.k+B.k)%modk,A.b^B.b,{sumrow(A.rows[0],B.rows[0],A.p*B.p,A.q*B.q),sumrow(A.rows[1],B.rows[1],A.p*B.p,A.q*B.q)}};}
inline bool insert(std::array<std::vector<Base>,32>&fam,const Base&A){auto&v=fam[id(A)];for(const auto&B:v)if(sub(B.rows,A.rows))return false;v.erase(std::remove_if(v.begin(),v.end(),[&](const Base&B){return sub(A.rows,B.rows);}),v.end());v.push_back(A);return true;}
struct Context {Base base;int c=-1,g=0,m=0,sign=0;bool interior=true;};
inline std::vector<Context> direct(){std::vector<Context> v;for(int g=0;g<2;++g)for(int m=0;m<2;++m)if(g||m)for(int c=0;c<2;++c)if(!g||c)for(int z=0;z<=m;++z){int p=(g+m)&1;U r=0;for(int x=0;x<(g?2:1);++x)for(int y=0;y<(m?2:1);++y){int a=(g+m-p)/2+x+y,b=(g+m-p)/2+x+(y^z);r|=1u<<(4*a+b);}v.push_back({{p,p,0,(g+m+z)&1,{r,r}},c,g,m,z,false});}return v;}
inline std::vector<Base> primitive(int pi){std::vector<Base> v;int modk=pi?4:2;for(int p=0;p<2;++p)for(int q=0;q<2;++q)for(int k=0;k<modk;++k)if((p+q+pi*k)%2==0)for(int b=0;b<2;++b){int g=(b-(p+q+pi*k)/2)&1;v.push_back({p,q,k,b,{rectangle(p,q,g),rectangle(p,q,g^(k&1))}});}return v;}
inline std::vector<Base> baseline_closure(int pi){auto seeds=primitive(pi);std::array<std::vector<Base>,32> fam;for(auto a:seeds)insert(fam,a);for(;;){std::vector<Base> snapshot;for(auto&v:fam)snapshot.insert(snapshot.end(),v.begin(),v.end());bool changed=false;for(auto a:snapshot)for(auto b:seeds)changed|=insert(fam,join(a,b,pi?4:2));if(!changed){std::vector<Base> out;for(auto&v:fam)out.insert(out.end(),v.begin(),v.end());return out;}}}
inline bool loop(int l,int x){x&=3;return l==0?x==0:l==1?x==2:(x&1)!=0;}
inline bool compatible(const K&A,const Context&C,int l,int r,int pi){auto B=C.base;if((A.p^B.p)!=pi||(A.q^B.q)!=pi||((A.k+B.k)&1))return false;if(C.c>=0&&C.c!=A.c)return false;if(C.g&&A.d)return false;if(C.m&&(A.m||A.n))return false;if(((A.b+B.b+A.c+(l==2)+(r==2)+pi*((A.k+B.k+2)/2))&1)!=1)return false;
 // A direct-only exterior has known a=sign and f=0. For a nonempty interior we relax a.
 if(!C.interior&&!(A.f||l==2||r==2)&&((A.a+C.sign+A.c+(l==1)+(r==1))&1))return false;
 return true;}
inline bool root_compatible(const K&A,int l,int r,int pi){return A.g&&A.p==pi&&A.q==pi&&!(A.k&1)&&((A.b+A.c+(l==2)+(r==2)+pi*((A.k+2)/2))&1)==1&&((A.f||l==2||r==2)||!((A.a+A.c+(l==1)+(r==1))&1));}
inline Mask root_req(int l,int r){Mask out{};for(int s=0;s<4;++s)for(int t=0;t<4;++t)for(int x=0;x<4;++x)if(loop(l,s-x))for(int y=0;y<4;++y)if(loop(r,t-y))out[4*s+t]|=1u<<(4*x+y);return out;}
inline Mask req(const K&A,const Context&C,int l,int r){Mask out{};const Base&B=C.base;int cx=A.p*B.p,cy=A.q*B.q;for(int s=0;s<4;++s)for(int t=0;t<4;++t)if(((s^t)&1)==A.c){U row=B.rows[s&1];for(int i=0;i<16;++i)if(row>>i&1)for(int x=0;x<4;++x)if(loop(l,s-x-i/4-cx))for(int y=0;y<4;++y)if(loop(r,t-y-i%4-cy))out[4*s+t]|=1u<<(4*x+y);}return out;}
inline void add_req(std::vector<Mask>&v,const Mask&m){for(const auto&x:v)if(sub(x,m))return;v.erase(std::remove_if(v.begin(),v.end(),[&](const Mask&x){return sub(m,x);}),v.end());v.push_back(m);}
struct Filter {
 int pi;
 std::array<std::vector<Mask>,4096> all{},conn{};
 size_t all_count=0,conn_count=0;
 explicit Filter(int parity):pi(parity){int modk=pi?4:2;auto seeds=primitive(pi),base=baseline_closure(pi);auto dir=direct();std::vector<Context> general=dir,connected;for(auto a:seeds)connected.push_back({a,-1,0,0,0,true});for(auto a:base){general.push_back({a,-1,0,0,0,true});for(auto d:dir){d.base=join(a,d.base,modk);d.interior=true;general.push_back(d);}}
  std::cerr<<"EXTERIOR pi="<<pi<<" connected_templates="<<seeds.size()<<" baseline_templates="<<base.size()<<" direct_templates="<<dir.size()<<" general_templates="<<general.size()<<"\n";
  for(int z=0;z<4096;++z){K A=decode(z);if(A.k>=modk||((A.p+A.q+pi*A.k)&1)||(A.f&&A.a)||(A.d&&(!A.c||!A.g)))continue;for(int l=0;l<3;++l)for(int r=0;r<3;++r){if(root_compatible(A,l,r,pi))add_req(all[z],root_req(l,r));for(const auto&B:general)if(compatible(A,B,l,r,pi))add_req(all[z],req(A,B,l,r));for(const auto&B:connected)if(compatible(A,B,l,r,pi))add_req(conn[z],req(A,B,l,r));}auto ord=[](const Mask&a,const Mask&b){return pop(a)<pop(b);};std::sort(all[z].begin(),all[z].end(),ord);std::sort(conn[z].begin(),conn[z].end(),ord);all_count+=all[z].size();conn_count+=conn[z].size();}
  std::cerr<<"EXTERIOR requirements="<<all_count<<" connected_requirements="<<conn_count<<"\n";
 }
 bool good(int key,const Mask&m)const{for(const auto&r:all[key])if(!hit(m,r))return false;return true;}
 bool connected_good(int key,const Mask&m)const{for(const auto&r:conn[key])if(!hit(m,r))return false;return true;}
};
} // namespace ep85
