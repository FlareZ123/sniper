// Exact projected-ray simplicial score verifier for signed geometric variables
// plus an independent symmetric real random variable. Compile with g++ -O3 -std=c++17.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <stdexcept>
#include <string>
#include <unordered_map>
#include <vector>
using I=int64_t;using W=__int128_t;constexpr int MAXN=10;constexpr I LIM=I(1)<<50;
using Ray=std::array<I,MAXN>;using Mass=std::array<W,2>;
struct Form{Ray h;W a,b;};struct Hash{size_t operator()(const Ray&h)const{uint64_t x=0x9e3779b97f4a7c15ULL;for(I a:h){x^=uint64_t(a)+0x9e3779b97f4a7c15ULL+(x<<6)+(x>>2);}return x;}};
int n,mask,pc,nc;W den,constant;std::vector<Form> forms;uint64_t nodes,leaves,maxdepth;
std::string str(W x){if(x==0)return "0";bool neg=x<0;if(neg)x=-x;std::string s;while(x){s+=char('0'+x%10);x/=10;}if(neg)s+='-';std::reverse(s.begin(),s.end());return s;}
W gcd128(W a,W b){if(a<0)a=-a;if(b<0)b=-b;while(b!=0){W c=a%b;a=b;b=c;}return a;}
I norm(Ray&h,int k){I g=0;for(int j=0;j<k;j++)g=std::gcd(g,h[j]);if(!g)return 0;for(int j=0;j<k;j++)h[j]/=g;int j=0;while(!h[j])j++;if(h[j]<0){for(int q=0;q<k;q++)h[q]=-h[q];return -1;}return 1;}
W score_min(const Form&f){return std::min({3*f.a,3*f.b,f.a+f.b});}
W score_max(const Form&f){return std::max({3*f.a,3*f.b,f.a+f.b});}
std::pair<I,I> signs(const Ray&h,int k){I lo=0,hi=0;for(int j=0;j<k;j++){lo=std::min(lo,h[j]);hi=std::max(hi,h[j]);}return {lo,hi};}
// All vectors are expressed in the current simplicial generator basis.
Ray transform(const Ray&h,int k,int p,int m,I A,I B,int child){Ray out{};int j=0;for(int i=0;i<k;i++)if(i!=p&&i!=m)out[j++]=h[i];if(child<2)out[j++]=h[child==0?p:m];W v=W(A)*h[m]+W(B)*h[p];if(v>=-LIM&&v<=LIM){out[j]=I(v);return out;}
 // If the new coordinate is large, normalize the whole transformed form by gcd first.
 W g=v;for(int i=0;i<j;i++)g=gcd128(g,out[i]);if(g<0)g=-g;assert(g>0);v/=g;if(v<-LIM||v>LIM)throw std::runtime_error("projection bound exceeded");for(int i=0;i<j;i++)out[i]=I(W(out[i])/g);out[j]=I(v);return out;}
using Dict=std::unordered_map<Ray,Mass,Hash>;
void insert(Dict&dict,Ray h,int k,W a,W b,W&score){I o=norm(h,k);if(!o){score+=a+b;return;}if(o<0)std::swap(a,b);auto&v=dict[h];v[0]+=a;v[1]+=b;}
std::vector<Form> list(Dict&d){std::vector<Form> f;f.reserve(d.size());for(auto&[h,m]:d)f.push_back({h,m[0],m[1]});std::sort(f.begin(),f.end(),[](auto&a,auto&b){return a.h<b.h;});return f;}
bool rec(int k,const std::vector<Form>&input,W score,int depth){nodes++;maxdepth=std::max(maxdepth,(uint64_t)depth);W lower=score;std::vector<Form> mixed;mixed.reserve(input.size());W spread=-1;Ray best{};bool found=false;
 for(auto&f:input){auto [lo,hi]=signs(f.h,k);if(lo<0&&hi>0){mixed.push_back(f);W mn=score_min(f);lower+=mn;W diff=score_max(f)-mn;if(diff>spread){spread=diff;best=f.h;found=true;}}else{W add=hi>0?3*f.a:lo<0?3*f.b:f.a+f.b;score+=add;lower+=add;}}
 if(lower>=den){leaves++;return true;}if(!found){std::cerr<<"FAIL score="<<str(score)<<"/"<<str(den)<<" k="<<k<<" depth="<<depth<<" nodes="<<nodes<<"\n";return false;}
 int p=std::max_element(best.begin(),best.begin()+k)-best.begin(),m=std::min_element(best.begin(),best.begin()+k)-best.begin();assert(best[p]>0&&best[m]<0);I g=std::gcd(best[p],-best[m]),A=best[p]/g,B=-best[m]/g;
 // A full-dimensional child transform is invertible: no need to aggregate newly coincident rays.
 for(int child=0;child<3;child++){int nk=k-(child==2);W sc=score;std::vector<Form> out;Dict d;if(child<2)out.reserve(mixed.size());else d.reserve(mixed.size());
  for(auto&f:mixed){Ray h=transform(f.h,k,p,m,A,B,child);auto [lo,hi]=signs(h,nk);if(lo<0&&hi>0){if(child<2)out.push_back({h,f.a,f.b});else insert(d,h,nk,f.a,f.b,sc);}else sc+=hi>0?3*f.a:lo<0?3*f.b:f.a+f.b;}
  if(child==2)out=list(d);if(!rec(nk,out,sc,depth+1))return false;
 }return true;
}
void build(){int k=n-1,bits=2*k+1;std::vector<int>s(k),cap(k),x(k,-1);for(int i=0;i<k;i++){s[i]=(mask&(1<<(k-1-i)))?-1:1;cap[i]=s[i]>0?pc:nc;bits+=cap[i];}if(bits>120)throw std::runtime_error("too many dyadic bits");den=W(1)<<bits;constant=0;Dict d;
 while(true){int exp=2*k+1;Ray h{};I z=0;for(int j=0;j<k;j++){exp+=x[j]-(s[j]>0&&x[j]==pc);z+=s[j]*x[j];h[j]=z;}assert(exp>=0&&exp<=bits);h[k]=1;insert(d,h,n,den>>exp,0,constant);h[k]=-1;insert(d,h,n,den>>exp,0,constant);
 int j=k-1;while(j>=0&&x[j]==cap[j]){x[j]=-1;j--;}if(j<0)break;++x[j];}
 forms=list(d);}
int main(int argc,char**argv){if(argc!=5){std::cerr<<"usage: signcone-sym k mask poscap negcap\n";return 2;}n=std::stoi(argv[1])+1;mask=std::stoi(argv[2]);pc=std::stoi(argv[3]);nc=std::stoi(argv[4]);if(n<2||n>MAXN||mask<0||mask>=(1<<(n-1))||pc<1||nc<1||pc>30||nc>30)return 2;build();nodes=leaves=maxdepth=0;
 for(int f=2;f<(1<<n);f++)if(f&2){std::vector<int> idx;for(int i=0;i<n;i++)if(f&(1<<(n-1-i)))idx.push_back(i);int k=idx.size();W sc=constant;Dict d;d.reserve(forms.size());for(auto&form:forms){Ray h{};for(int j=0;j<k;j++)h[j]=form.h[idx[j]];auto[lo,hi]=signs(h,k);if(lo<0&&hi>0)insert(d,h,k,form.a,form.b,sc);else sc+=hi>0?3*form.a:lo<0?3*form.b:form.a+form.b;}if(!rec(k,list(d),sc,0)){std::cerr<<"root support="<<f<<"\n";return 1;}}
 std::cout<<"k="<<n-1<<" mask="<<mask<<" pc="<<pc<<" nc="<<nc<<" forms="<<forms.size()<<" nodes="<<nodes<<" leaves="<<leaves<<" depth="<<maxdepth<<" PASS\n";}
