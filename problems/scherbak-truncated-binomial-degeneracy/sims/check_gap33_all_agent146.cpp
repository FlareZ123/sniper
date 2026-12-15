// Exact polynomial coefficient certificate for the small-index gap (3,3) cases.
// Compile: g++ -O2 -std=c++17 check_gap33_all_agent146.cpp -lgmpxx -lgmp -o check33
#include <gmpxx.h>
#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <map>
#include <numeric>
#include <vector>
using Z=mpz_class; using P=std::vector<Z>;
P trim(P a){while(a.size()>1&&a.back()==0)a.pop_back();return a;}
P add(const P&a,const P&b){P c(std::max(a.size(),b.size()));for(size_t i=0;i<a.size();++i)c[i]+=a[i];for(size_t i=0;i<b.size();++i)c[i]+=b[i];return trim(c);}
P scale(P a,const Z&k){for(auto& x:a)x*=k;return trim(a);}
P sub(const P&a,const P&b){return add(a,scale(b,-1));}
size_t bits(const P&a){size_t m=0;for(auto&x:a)m=std::max(m,mpz_sizeinbase(x.get_mpz_t(),2));return m;}
Z pack(const P&a,size_t k){std::vector<unsigned char> pos(k*a.size()),neg(k*a.size());for(size_t i=0;i<a.size();++i){if(a[i]!=0)mpz_export((a[i]>0?pos:neg).data()+k*i,nullptr,-1,1,0,0,a[i].get_mpz_t());}Z p,n;mpz_import(p.get_mpz_t(),pos.size(),-1,1,0,0,pos.data());mpz_import(n.get_mpz_t(),neg.size(),-1,1,0,0,neg.data());return p-n;}
P mul(const P&a,const P&b){size_t n=a.size()+b.size()-1;if(std::min(a.size(),b.size())<=8){P c(n);for(size_t i=0;i<a.size();++i)for(size_t j=0;j<b.size();++j)mpz_addmul(c[i+j].get_mpz_t(),a[i].get_mpz_t(),b[j].get_mpz_t());return trim(c);}size_t k=(bits(a)+bits(b)+64+7)/8; // < 2^(8k-1) by the triangle inequality, since min lengths < 2^63
 Z p=pack(a,k)*pack(b,k);std::vector<unsigned char> buf(k*n);for(size_t j=0;j<n;++j)buf[k*(j+1)-1]=128;Z offset;mpz_import(offset.get_mpz_t(),buf.size(),-1,1,0,0,buf.data());p+=offset;assert(p>=0);assert(mpz_sizeinbase(p.get_mpz_t(),2)<=8*k*n);std::fill(buf.begin(),buf.end(),0);mpz_export(buf.data(),nullptr,-1,1,0,0,p.get_mpz_t());Z half=Z(1)<<(8*k-1);P c(n);for(size_t j=0;j<n;++j){mpz_import(c[j].get_mpz_t(),k,-1,1,0,0,buf.data()+k*j);c[j]-=half;}return trim(c);}
P product(const P&a,const P&b,const P&c){return mul(mul(a,b),c);}
// M0 = determinant of coefficient rows t^5,t^4,t^3,t^2,t^0 and columns tK,K,t^2T,tT,T.
// 0 means the zero polynomial; 1..5 are A..E; 6..9 are h,u,v,w.
P determinant(const std::array<P,10>& a){const int mat[5][5]={{1,0,6,0,0},{2,1,7,6,0},{3,2,8,7,6},{4,3,9,8,7},{0,5,0,0,9}};std::array<int,5> p={0,1,2,3,4};std::map<std::array<int,3>,P> group;do{std::array<int,3> key;bool zero=false;int inversions=0,j=0;for(int i=0;i<5;++i){if(!mat[p[i]][i]){zero=true;break;}if(i>=2)key[j++]=mat[p[i]][i];for(int k=0;k<i;++k)inversions+=p[k]>p[i];}if(zero)continue;std::sort(key.begin(),key.end());P c=mul(a[mat[p[0]][0]],a[mat[p[1]][1]]);if(inversions%2)c=scale(c,-1);auto it=group.find(key);if(it==group.end())group[key]=c;else it->second=add(it->second,c);}while(std::next_permutation(p.begin(),p.end()));P r={0};std::map<std::pair<int,int>,P> pair;for(auto&[key,c]:group){auto id=std::make_pair(key[0],key[1]);auto it=pair.find(id);if(it==pair.end())it=pair.emplace(id,mul(a[id.first],a[id.second])).first;r=add(r,mul(c,mul(it->second,a[key[2]])));}return r;}
size_t check(int b){int q0=std::max(4,b-4);P q={q0,1},qp1={q0+1,1},qp2={q0+2,1},qm1={q0-1,1},qm2={q0-2,1};Z B=b;Z A=B*(b-1)*(b+2)*(b+3);P b0=scale(add(scale(q,B),{2}),2*B*(b+3));P c0=add(add(scale(mul(q,q),3*B*B+3*B+2),scale(q,-3*B*B+13*B+6)),{2*B*B-6*B+4});P d0=scale(product(qm1,qp2,add(scale(q,b+1),{1-b})),2);P e0=mul(mul(qm2,qm1),mul(qp1,qp2));std::array<P,4> r={P{1},P{0},P{0},P{0}},old=r;P f={1};Z Ap=1;for(int j=1;j<b;++j){f=mul(f,{b+q0-j,1});Ap*=A;r={add(scale(mul(e0,r[3]),-j),scale(f,Ap)),scale(sub(scale(r[0],A),mul(d0,r[3])),j),scale(sub(scale(r[1],A),mul(c0,r[3])),j),scale(sub(scale(r[2],A),mul(b0,r[3])),j)};if(j==b-4)old=r;}P k=scale(product(q,qp1,qp2),(b-3)*A*A*A);for(int i=0;i<4;++i)r[i]=sub(scale(r[i],B),mul(k,old[i]));std::array<P,10> coeff={P{0},P{A},b0,c0,d0,e0,r[3],r[2],r[1],r[0]};P M=determinant(coeff);if(M.size()!=size_t(3*b-4)||!std::all_of(M.begin(),M.end(),[](const Z&x){return x>0;})){std::cerr<<"FAIL b="<<b<<" degree="<<M.size()-1<<" negatives="<<std::count_if(M.begin(),M.end(),[](const Z&x){return x<0;})<<"\n";std::exit(1);}return M.size();}
int main(int argc,char**argv){int lo=argc>1?std::stoi(argv[1]):4,hi=argc>2?std::stoi(argv[2]):200;size_t total=0;for(int b=lo;b<hi;++b){total+=check(b);if(b%20==0)std::cerr<<"PASS through b="<<b<<"\n";}std::cout<<"PASS: "<<hi-lo<<" symbolic middle-index cases, "<<total<<" strictly positive coefficients\n";}
