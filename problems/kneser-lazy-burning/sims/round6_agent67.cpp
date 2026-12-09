// Exact unit-slack Kneser round-burning certificates for k=6.
// Compile: g++ -O3 -std=c++17 round6_agent67.cpp -o round6_agent67
// Run: ./round6_agent67 4; ./round6_agent67 5; ./round6_agent67 6
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <functional>
#include <iostream>
#include <map>
#include <unordered_set>
#include <vector>
using U=std::uint64_t;
using I=std::int64_t;
I choose(int n,int a){I z=1;for(int j=1;j<=a;j++)z=z*(n-j+1)/j;return z;}
struct Model{
 int r,k=6,n,g; U cap=0,guard=0;
 std::vector<int> c,cell;std::vector<U> unit,src,all;
 Model(int R,const std::vector<U>& sources):r(R),n(R*6+1){
  std::map<int,int> sizes,ids;std::vector<int> masks(n);
  for(int i=0;i<n;i++){
   for(int j=0;j<(int)sources.size();j++)if((sources[j]>>i)&1)masks[i]|=1<<j;
   sizes[masks[i]]++;
  }
  g=sizes.size();assert(g<=16);
  for(auto [m,z]:sizes){ids[m]=c.size();c.push_back(z);assert(z<=7);}
  for(int m:masks)cell.push_back(ids[m]);
  for(int j=0;j<g;j++){U u=U(1)<<(4*j);unit.push_back(u);cap+=c[j]*u;guard+=8*u;}
  for(U s:sources){assert(__builtin_popcountll(s)==k&&!(s>>n));U v=0;for(int i=0;i<n;i++)if((s>>i)&1)v+=unit[cell[i]];src.push_back(v);}
  gen(0,k,0);I w=0;for(U v:all)w+=weight(v);assert(w==choose(n,k));
 }
 int digit(U v,int j)const{return (v>>(4*j))&7;}
 I weight(U v)const{I w=1;for(int j=0;j<g;j++)w*=choose(c[j],digit(v,j));return w;}
 void gen(int j,int rem,U v){if(j==g){if(!rem)all.push_back(v);return;}for(int a=0;a<=std::min(rem,c[j]);a++)gen(j+1,rem-a,v+a*unit[j]);}
 bool fits(U v)const{return !(v&guard)&&(((cap|guard)-v)&guard)==guard;}
 std::unordered_set<U> propagate(const std::unordered_set<U>& f)const{
  // Bounded (r-1)-fold sum of previous-round witness profiles.
  std::unordered_set<U> sums{0};
  for(int i=0;i<r-1;i++){
   std::unordered_set<U> next;next.reserve(2*sums.size());
   for(U x:sums)for(U y:f){U z=x+y;if(fits(z))next.insert(z);}
   sums.swap(next);if(sums.empty())break;
  }
  auto out=f;
  for(U z:sums){U w=cap-z;for(int j=0;j<g;j++)if(digit(w,j))out.insert(w-unit[j]);}
  return out;
 }
 std::unordered_set<U> run(bool trace=false)const{
  std::unordered_set<U> f;
  for(int t=0;t<r+3;t++){
   if(t>=r-1)f=propagate(f);
   if(t<(int)src.size())f.insert(src[t]);
   if(trace){I w=0;for(U v:f)w+=weight(v);std::cout<<"round "<<t+1<<" profiles "<<f.size()<<" vertices "<<w<<"\n";}
  }
  return f;
 }
 std::pair<I,int> missing(const std::unordered_set<U>& f)const{
  I m=0;std::vector<int> degree(g);
  for(U a:all)if(!f.count(a)){I w=weight(a);m+=w;for(int j=0;j<g;j++)degree[j]=std::min<I>(3,degree[j]+w*digit(a,j)/c[j]);}
  int safe=0;for(int j=0;j<g;j++)if(degree[j]<=2)safe+=c[j];return {m,safe};
 }
};
std::vector<U> core(int r){std::vector<U> s;for(int i=0;i<r-1;i++)s.push_back(U(63)<<(6*i));return s;}
void fixed(int r,U x,U y){auto s=core(r);s.push_back(x);s.push_back(y);Model m(r,s);std::cout<<"FIXED r="<<r<<" n="<<m.n<<" X="<<x<<" Y="<<y<<" total="<<choose(m.n,6)<<"\n";auto f=m.run(true);assert(f.size()==m.all.size());assert(m.missing(f).first==0);}
void census(){
 int r=4,p=3,k=6;auto s=core(r);std::vector<int>x(r),u(r),v(r);I nx=0,ny=0,best=choose(25,6);int maxsafe=0;
 // Sorted X counts on the three interchangeable core blocks. For each X,
 // Y is canonical under the stabilizer: sorted (inside-X,outside-X) counts
 // among core blocks with equal X count. The reservoir is distinguished.
 std::function<void(int,int)> X=[&](int i,int rem){
  if(i==r){if(rem)return;nx++;U xx=0;for(int j=0;j<r;j++)xx|=((U(1)<<x[j])-1)<<(k*j);
   std::function<void(int,int)>Y=[&](int j,int t){
    if(j==r){if(t)return;ny++;U yy=0;for(int a=0;a<r;a++){yy|=((U(1)<<u[a])-1)<<(k*a);yy|=((U(1)<<v[a])-1)<<(k*a+x[a]);}
     auto ss=s;ss.push_back(xx);ss.push_back(yy);Model m(r,ss);auto [miss,safe]=m.missing(m.run());best=std::min(best,miss);maxsafe=std::max(maxsafe,safe);
     assert(miss>1&&safe<k);return;
    }
    int c=k+(j==p);for(int a=0;a<=std::min(x[j],t);a++)for(int b=0;b<=std::min(c-x[j],t-a);b++){
     if(j>0&&j<p&&x[j]==x[j-1]&&std::make_pair(a,b)<std::make_pair(u[j-1],v[j-1]))continue;
     u[j]=a;v[j]=b;Y(j+1,t-a-b);
    }
   };Y(0,k);return;
  }
  int lo=(i>0&&i<p)?x[i-1]:0;for(int a=lo;a<=std::min(k,rem);a++){x[i]=a;X(i+1,rem-a);}
 };X(0,k);
 assert(nx==23&&ny==7260&&best==3510&&maxsafe<6);
 std::cout<<"CENSUS r=4 X="<<nx<<" XY="<<ny<<" min_missing="<<best<<" max_safe="<<maxsafe<<" PASS\n";
}
int main(int argc,char**argv){int mode=argc==2?std::atoi(argv[1]):0;if(!mode||mode==4)census();if(!mode||mode==5)fixed(5,1006633728ULL,1350599744ULL);if(!mode||mode==6)fixed(6,64424510468ULL,86033696769ULL);assert(!mode||(4<=mode&&mode<=6));}
