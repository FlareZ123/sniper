// Exact simplicial sign-score checker. C++17; checked 50-bit ray components.
// Compile: g++ -O3 -std=c++17 signcone.cpp -o signcone
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <string>
#include <vector>
using I=int64_t;
using W=__int128_t;
constexpr int MAXN=12;
using FormRay=std::array<I,MAXN>;
using Ray=std::array<I,MAXN>;
constexpr I LIMIT=I(1)<<50;
struct Form{FormRay h;W p,m,z;};
int n,mask,pc,nc;W den,constant;std::vector<Form> forms;uint64_t nodes,leaves,maxdepth;
std::string str(W x){if(x==0)return "0";bool neg=x<0;if(neg)x=-x;std::string s;while(x){s+=char('0'+x%10);x/=10;}if(neg)s+='-';std::reverse(s.begin(),s.end());return s;}
W gcd128(W a,W b){if(a<0)a=-a;if(b<0)b=-b;while(b!=0){W c=a%b;a=b;b=c;}return a;}
I dot(const FormRay&h,const Ray&r){I z=0;for(int j=0;j<n;j++)z+=h[j]*r[j];return z;}
Ray intersection(const Ray&a,const Ray&b,I p,I m){std::array<W,MAXN> raw{};W g=0;for(int j=0;j<n;j++){raw[j]=W(p)*b[j]-W(m)*a[j];g=gcd128(g,raw[j]);}assert(g>0);Ray r{};for(int j=0;j<n;j++){W c=raw[j]/g;if(c<0||c>LIMIT)throw std::runtime_error("ray bound exceeded");r[j]=I(c);}return r;}
bool rec(const std::vector<Ray>&r,const std::vector<int>&unresolved,W score,int depth){
 nodes++;maxdepth=std::max(maxdepth,(uint64_t)depth);W lower=score;std::vector<int> mixed;int best=-1;W spread=-1;std::vector<I> bestds;
 for(int id:unresolved){auto &f=forms[id];std::vector<I> ds;bool pos=false,neg=false;for(auto&a:r){I d=dot(f.h,a);pos|=d>0;neg|=d<0;ds.push_back(std::move(d));}
  if(pos&&neg){mixed.push_back(id);W mn=std::min({f.p,f.m,f.z}),mx=std::max({f.p,f.m,f.z});lower+=mn;if(mx-mn>spread){spread=mx-mn;best=id;bestds=std::move(ds);}}
  else{W v=pos?f.p:neg?f.m:f.z;lower+=v;score+=v;}}
 if(lower>=den){leaves++;return true;}
 if(best<0){std::cerr<<"FAIL score="<<str(score)<<"/"<<str(den)<<" gap=";for(int j=0;j<n;j++){I w=0;for(auto&a:r)w+=a[j];std::cerr<<w<<",";}std::cerr<<"\n";return false;}
 int p=std::max_element(bestds.begin(),bestds.end())-bestds.begin(),m=std::min_element(bestds.begin(),bestds.end())-bestds.begin();assert(bestds[p]>0&&bestds[m]<0);
 Ray v=intersection(r[p],r[m],bestds[p],bestds[m]);
 std::vector<Ray> rest;for(int i=0;i<(int)r.size();i++)if(i!=p&&i!=m)rest.push_back(r[i]);
 rest.push_back(r[p]);rest.push_back(v);if(!rec(rest,mixed,score,depth+1))return false;
 rest[rest.size()-2]=r[m];if(!rec(rest,mixed,score,depth+1))return false;
 rest.erase(rest.end()-2);return rec(rest,mixed,score,depth+1);
}
void build(){int bits=2*n;std::vector<int>s(n),cap(n),x(n,-1);for(int i=0;i<n;i++){s[i]=(mask&(1<<(n-1-i)))?-1:1;cap[i]=s[i]>0?pc:nc;bits+=cap[i];}if(bits>120)throw std::runtime_error("too many dyadic bits");den=W(1)<<bits;constant=0;std::map<FormRay,std::array<W,2>> ray;
 while(true){int exp=2*n;FormRay h{};I z=0,g=0;for(int j=0;j<n;j++){exp+=x[j]-(s[j]>0&&x[j]==pc);z+=s[j]*x[j];h[j]=z;g=std::gcd(g,z);}assert(exp>=0&&exp<=bits);W mass=den>>exp;if(!g)constant+=mass;else{for(int j=0;j<n;j++)h[j]/=g;int k=0;while(!h[k])k++;bool flip=h[k]<0;if(flip)for(int j=0;j<n;j++)h[j]=-h[j];ray[h][flip]+=mass;}
  int j=n-1;while(j>=0&&x[j]==cap[j]){x[j]=-1;j--;}if(j<0)break;++x[j];}
 forms.clear();for(auto &[h,m]:ray)forms.push_back({h,3*m[0],3*m[1],m[0]+m[1]});}
int main(int argc,char**argv){if(argc!=5){std::cerr<<"usage: signcone n mask poscap negcap\n";return 2;}n=std::stoi(argv[1]);mask=std::stoi(argv[2]);pc=std::stoi(argv[3]);nc=std::stoi(argv[4]);if(n<1||n>MAXN||mask<0||mask>=(1<<n)||pc<1||nc<1||pc>30||nc>30)return 2;build();nodes=leaves=maxdepth=0;std::vector<int> ids(forms.size());std::iota(ids.begin(),ids.end(),0);
 for(int f=1;f<(1<<n);f+=2){std::vector<Ray> r;for(int i=0;i<n;i++)if(f&(1<<(n-1-i))){Ray e{};e[i]=1;r.push_back(e);}if(!rec(r,ids,constant,0))return 1;}
 std::cout<<"n="<<n<<" mask="<<mask<<" pc="<<pc<<" nc="<<nc<<" forms="<<forms.size()<<" nodes="<<nodes<<" leaves="<<leaves<<" depth="<<maxdepth<<" PASS\n";
}
