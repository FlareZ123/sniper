// Discovery and exact-residual certificate generation for all Ferrers 95 shapes.
#include <algorithm>
#include <cmath>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <vector>
#include <map>
#include <zlib.h>
using I=std::int64_t;
static constexpr I M=1000000;
static I B[96];
static std::vector<int> prefix;
static gzFile cert;
static std::string buffer;
void flush_buffer(){if(!buffer.empty()){if(gzwrite(cert,buffer.data(),buffer.size())!=int(buffer.size()))throw std::runtime_error("certificate write failed");buffer.clear();}}
void emit(unsigned char c){buffer.push_back(char(c));if(buffer.size()>=65536)flush_buffer();}
void emit_varint(I n){if(n<0)throw std::runtime_error("negative varint");while(n>=128){emit((n&127)|128);n>>=7;}emit(n);}
static unsigned long long nodes=0,prunes=0,solves=0,squares=0,branches=0;
int coord(int r){return (r&1)?(r+1)/2:-r/2;}
std::vector<int> envelope(int left,int maxpart){
 auto r=prefix;
 for(int j=1;j<=left;++j)r.push_back(std::min(maxpart,left/j));
 return r;
}
bool row_test(const std::vector<int>&r,bool trans){
 std::vector<int> s=r;
 if(trans){s.assign(r[0],0);for(int j=0;j<r[0];++j)for(int a:r)s[j]+=(a>j);}
 std::vector<int> order;
 for(int j=((int(s.size())-1)/2)*2;j>=0;j-=2)order.push_back(j);
 for(int j=1;j<int(s.size());j+=2)order.push_back(j);
 I p=0;
 for(int ix:order){
  I a=(trans?48*M-10*B[s[ix]]:48*M-15*B[s[ix]]);
  if(!p)p=a/2;
  else if(trans)p=(2*a*p-225*M*M)/(4*p);
  else p=(a*p-50*M*M)/(2*p);
  if(p<=0)return false;
 }
 return true;
}
bool squares_test(const std::vector<int>&r,std::vector<I>&v){
 ++solves;
 std::vector<std::pair<int,int>> pts;
 for(int i=0;i<int(r.size());++i)for(int j=0;j<r[i];++j)pts.push_back({coord(i),coord(j)});
 std::sort(pts.begin(),pts.end());int n=pts.size();
 std::map<std::pair<int,int>,int> ix;for(int k=0;k<n;++k)ix[pts[k]]=k;
 std::vector<std::vector<std::pair<int,int>>> adj(n);
 int bw=0;
 for(int k=0;k<n;++k){auto [x,y]=pts[k];for(auto [dx,dy,w]:std::vector<std::tuple<int,int,int>>{{1,0,10},{-1,0,10},{0,1,15},{0,-1,15}}){auto it=ix.find({x+dx,y+dy});if(it!=ix.end()){adj[k].push_back({it->second,w});bw=std::max(bw,std::abs(k-it->second));}}}
 std::vector<double>L(n*n,0),x(n,0),y(n,0);
 for(int k=0;k<n;++k){L[k*n+k]=48;for(auto[j,w]:adj[k])if(j<k)L[k*n+j]=-w;}
 for(int i=0;i<n;++i)for(int j=std::max(0,i-bw);j<=i;++j){
  double s=L[i*n+j];for(int k=std::max(0,i-bw);k<j;++k)s-=L[i*n+k]*L[j*n+k];
  if(i==j){if(s<=1e-9)return false;L[i*n+j]=std::sqrt(s);}else L[i*n+j]=s/L[j*n+j];
 }
 for(int i=0;i<n;++i){double s=1;for(int k=std::max(0,i-bw);k<i;++k)s-=L[i*n+k]*y[k];y[i]=s/L[i*n+i];}
 for(int i=n-1;i>=0;--i){double s=y[i];for(int k=i+1;k<std::min(n,i+bw+1);++k)s-=L[k*n+i]*x[k];x[i]=s/L[i*n+i];}
 v.resize(n);
 for(int i=0;i<n;++i){if(!std::isfinite(x[i])||x[i]<=0||x[i]>1e10)return false;v[i]=std::llround(x[i]*50);if(v[i]<=0)return false;}
 for(int i=0;i<n;++i){I value=48*v[i];for(auto[j,w]:adj[i])value-=w*v[j];if(value<=0)return false;}
 return true;
}
bool recurse(int left,int maxpart){
 ++nodes;
 if(nodes%100000==0)std::cerr<<"nodes "<<nodes<<" prunes "<<prunes<<" squares "<<squares<<" solves "<<solves<<" prefix "<<prefix.size()<<"\n";
 auto r=envelope(left,maxpart);
 if(!r.empty()){
  if(row_test(r,false)){emit(1);++prunes;return true;}
  if(row_test(r,true)){emit(2);++prunes;return true;}
  if(left<=30){std::vector<I>v;if(squares_test(r,v)){emit(3);for(I a:v)emit_varint(a);++prunes;++squares;return true;}}
 }
 if(!left){std::cerr<<"UNRESOLVED SHAPE";for(int a:prefix)std::cerr<<' '<<a;std::cerr<<'\n';return false;}
 emit(0);++branches;
 for(int a=std::min(left,maxpart);a>=1;--a){prefix.push_back(a);if(!recurse(left-a,a))return false;prefix.pop_back();}
 return true;
}
int main(){
 for(int r=1;r<=95;++r)B[r]=std::ceil(2*std::cos(std::acos(-1.0)/(r+1))*M);
 cert=gzopen("ferrers95-cover96.bin.gz","wb9");if(!cert)throw std::runtime_error("cannot create certificate");
 for(char c:std::string("F95V1\n"))emit(c);for(int r=1;r<=95;++r)emit_varint(B[r]);
 bool ok=recurse(95,95);flush_buffer();if(gzclose(cert)!=Z_OK)throw std::runtime_error("certificate close failed");
 std::cout<<"ok "<<ok<<" nodes "<<nodes<<" branches "<<branches<<" prunes "<<prunes<<" square_vectors "<<squares<<" solves "<<solves<<'\n';
 return ok?0:1;
}
