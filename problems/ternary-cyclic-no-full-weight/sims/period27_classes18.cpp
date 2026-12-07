#include <array>
#include <algorithm>
#include <cassert>
#include <iostream>
#include <numeric>
#include <stdexcept>
#include <set>
#include <vector>
using V=std::vector<int>;
int mod(int x){x%=3;return x<0?x+3:x;}
int wt(unsigned x){int n=0;for(;x;x&=x-1)++n;return n;}
int ADD[27][27],MUL[27][27],NEG[27],FROB[27],TRACE[27];
std::array<int,3> dig(int a){return {a%3,a/3%3,a/9%3};}
int val(int a,int b,int c){return mod(a)+3*mod(b)+9*mod(c);}
void init(){for(int a=0;a<27;++a){auto x=dig(a);NEG[a]=val(-x[0],-x[1],-x[2]);for(int b=0;b<27;++b){auto y=dig(b);ADD[a][b]=val(x[0]+y[0],x[1]+y[1],x[2]+y[2]);int z[5]={};for(int i=0;i<3;++i)for(int j=0;j<3;++j)z[i+j]+=x[i]*y[j];for(int j=4;j>=3;--j){z[j-2]+=z[j];z[j-3]+=z[j];}MUL[a][b]=val(z[0],z[1],z[2]);}}
 for(int a=0;a<27;++a)FROB[a]=MUL[MUL[a][a]][a];
 for(int a=0;a<27;++a){assert(FROB[FROB[FROB[a]]]==a);TRACE[a]=ADD[ADD[a][FROB[a]]][FROB[FROB[a]]];assert(TRACE[a]<3);}}
struct Result{int upper,minweight,mask;V signs;};
Result census(const V&p,int h){int R=p.size(),r=R/3;assert(r<=8);V s(R);unsigned up=0;int best=r+1,mask=-1;V bs;assert(r==4);for(int a=0;a<(1<<R);++a){int sum=0;for(int i=0;i<R;++i)sum+=(s[i]=1+((a>>i)&1));if(mod(1+h*sum))continue;
 int m=0;for(int j=0;j<r;++j){int d=1;for(int i=0;i<R;++i)d=ADD[d][MUL[s[i]][p[(i+j)%R]]];if(d)m|=1<<j;}up|=1u<<m;if(wt(m)<best){best=wt(m);mask=m;bs=s;}
 if(best==2){assert(mask==5||mask==10);return{9,2,mask,bs};} // opposite pair and dilation already proves exact nine
 }
 for(int i=0;i<r;++i)for(int m=0;m<(1<<r);++m)if((m&(1<<i))&&(up>>(m^(1<<i))&1))up|=1u<<m;
 return{(1<<r)-wt(up),best,mask,bs};}
std::set<V> orbit(const V&p){int R=p.size();std::set<V>o;for(int a=1;a<R;++a)if(std::gcd(a,R)==1&&a%3==1)for(int b=0;b<R;++b){V t(R);for(int i=0;i<R;++i)t[i]=p[(a*i+b)%R];o.insert(t);}return o;}
void classify(int h){int r=4,R=12,total=0,nclasses=0;std::set<V>seen;int hist[17]={};int totalhist[17]={};V p(R);for(int a=0;a<27*27*27*27;++a){int x=a,sum=0;for(int i=0;i<r;++i){p[i]=x%27;x/=27;p[i+r]=FROB[p[i]];p[i+2*r]=FROB[p[i+r]];sum+=TRACE[p[i]];}if(mod(sum)!=2)continue;
 bool good=true;for(int k=0;k<=R/2;++k){int z=0;for(int i=0;i<r;++i)z+=TRACE[MUL[p[i]][p[(i+k)%R]]];if(mod(z)!=mod((k==R/2)-h)){good=false;break;}}
 if(!good)continue;++total;if(seen.count(p))continue;auto o=orbit(p);seen.insert(o.begin(),o.end());++nclasses;auto c=census(*o.begin(),h);++hist[c.upper];totalhist[c.upper]+=o.size();if(c.upper!=9){std::cout<<"nonexact h="<<h<<" p=";for(int i:*o.begin())std::cout<<i<<",";std::cout<<" upper="<<c.upper<<" min="<<c.minweight<<" orbit="<<o.size()<<"\n";}}
 assert(total==int(seen.size()));assert(total==648&&nclasses==27&&hist[9]==9&&hist[11]==18&&totalhist[9]==216&&totalhist[11]==432);std::cout<<"hmod3="<<h<<" total="<<total<<" classes="<<nclasses<<"\n";for(int i=0;i<17;++i)if(hist[i])std::cout<<"upper="<<i<<" classes="<<hist[i]<<" vectors="<<totalhist[i]<<"\n";
}
int powmod(int a,int k,int n){int b=1;while(k){if(k&1)b=int(1LL*b*a%n);a=int(1LL*a*a%n);k>>=1;}return b;}
void example(int n,int f,int g,const V&p,const V&e,const V&s){
 int h=f/3,R=12,r=4;assert(n-1==R*h&&f%3==0&&h%3!=0&&h%2==1);
 for(int d=2;d*d<=n;++d)assert(n%d!=0);
 int z=1;for(int j=1;j<=f;++j){z=z*3%n;assert((z==1)==(j==f));}
 z=1;for(int j=1;j<n;++j){z=z*g%n;assert((z==1)==(j==n-1));}
 V A{0},idx(n,-1);idx[0]=0;std::vector<V>C(R);
 for(int i=0;i<R;++i){A.push_back(powmod(g,i,n));for(int j=0;j<h;++j){int a=A.back()*powmod(27,j,n)%n;assert(idx[a]==-1);idx[a]=i+1;C[i].push_back(a);}}
 assert(std::find(idx.begin(),idx.end(),-1)==idx.end());assert(idx[3]==r+1);
 assert(e.size()==R+1&&p.size()==R&&s.size()==R);assert(std::any_of(e.begin(),e.end(),[](int a){return a!=0;}));
 int at1=e[0];for(int i=1;i<=R;++i)at1=ADD[at1][MUL[h%3][e[i]]];assert(at1==0);
 for(int i=0;i<R;++i){assert(p[(i+r)%R]==FROB[p[i]]);for(int j=0;j<=R;++j){int t=0;for(int b:C[i])t=ADD[t][e[idx[(A[j]-b+n)%n]]];assert(t==MUL[p[i]][e[j]]);}}
 assert(std::all_of(s.begin(),s.end(),[](int a){return a==1||a==2;}));assert(mod(1+h*std::accumulate(s.begin(),s.end(),0))==0);
 int mask=0;for(int j=0;j<R;++j){int d=1;for(int i=0;i<R;++i)d=ADD[d][MUL[s[i]][p[(i+j)%R]]];if(d)mask|=1<<(j%r);}
 assert(mask==10);assert(census(p,h%3).upper==9);std::cout<<"n="<<n<<" f="<<f<<" opposite pair mask="<<mask<<" exact count=9\n";
}
int main(){init();classify(1);classify(2);example(229,57,6,{0,9,16,24,0,16,13,19,0,13,9,21},{1,13,19,0,13,9,21,0,9,16,24,0,16},{2,2,2,1,2,1,2,2,2,1,2,1});example(277,69,111,{1,20,16,13,1,22,13,9,1,25,9,16},{2,13,9,1,25,9,16,1,20,16,13,1,22},{2,2,2,2,2,1,2,2,2,2,2,1});std::cout<<"all checks passed\n";}
