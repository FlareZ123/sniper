// Exhaustive restricted quartic-ratio search for U_{2,5}(3)+U_{1,2}(3).
// K=GF(3^8), E=GF(3^4). S0={(x,x^(3^i)+omega*x^(3^j)):x in E}.
// Enumerates s5 outside E x K modulo addition of S0 and ground scalars.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
constexpr int q=3,m=8,Q=6561,N=6560;
vector<uint16_t> addtab(size_t(Q)*Q); int neg[Q],lg[Q],ex[2*N],pw[m+1];
int add(int a,int b){return addtab[size_t(a)*Q+b];}
int sub(int a,int b){return add(a,neg[b]);}
int mul(int a,int b){return a&&b?ex[lg[a]+lg[b]]:0;}
int inv(int a){assert(a);return ex[N-lg[a]];}
int power(int a,int k){return k==0?1:a?ex[(int64_t(lg[a])*k)%N]:0;}
int poly_mul(int a,int b,int mod){int c[15]={},aa[8],bb[8];for(int i=0;i<8;i++){aa[i]=a%3;a/=3;bb[i]=b%3;b/=3;}for(int i=0;i<8;i++)for(int j=0;j<8;j++)c[i+j]=(c[i+j]+aa[i]*bb[j])%3;int p[8];for(int i=0;i<8;i++){p[i]=mod%3;mod/=3;}for(int i=14;i>=8;i--)if(c[i])for(int j=0;j<8;j++)c[i-8+j]=(c[i-8+j]+(3-c[i])*p[j])%3;int out=0;for(int i=7;i>=0;i--)out=3*out+c[i];return out;}
int setup(){pw[0]=1;for(int i=1;i<=m;i++)pw[i]=pw[i-1]*3;int mod=0;for(int p=1;p<Q;p++)if(p%3){fill(lg,lg+Q,-1);int x=1,k=0;for(;k<N;k++){if(!x||lg[x]>=0)break;lg[x]=k;ex[k]=x;x=poly_mul(x,3,p);}if(k==N&&x==1){mod=p;break;}}assert(mod);for(int i=0;i<N;i++)ex[N+i]=ex[i];for(int a=0;a<Q;a++){int x=a,s=0;for(int k=0;k<8;k++){s+=(3-x%3)%3*pw[k];x/=3;}neg[a]=s;}for(int a=0;a<Q;a++)for(int b=0;b<Q;b++){int x=a,y=b,z=0;for(int i=0;i<8;i++){z+=((x%3+y%3)%3)*pw[i];x/=3;y/=3;}addtab[size_t(a)*Q+b]=z;}return mod;}
int frank(vector<int> a){int p[8]={},r=0;for(int x:a){for(int i=7;i>=0&&x;i--){int d=x/pw[i]%3;if(!d)continue;if(!p[i]){p[i]=d==1?x:neg[x];r++;break;}x=sub(x,d==1?p[i]:neg[p[i]]);}}return r;}
struct Pair{int x,y;};
Pair pa(Pair a,Pair b){return {add(a.x,b.x),add(a.y,b.y)};}
int det(Pair a,Pair b){return sub(mul(a.x,b.y),mul(a.y,b.x));}
vector<int> span(const vector<int>& a){vector<int>s{0};for(int x:a){int n=s.size();for(int i=0;i<n;i++)s.push_back(add(s[i],x));for(int i=0;i<n;i++)s.push_back(sub(s[i],x));}return s;}
bool ground(int x){return x==0||x==1||x==2;}
int canon(int x){return min(x,neg[x]);}
int main(int argc,char**argv){int i=argc>1?atoi(argv[1]):1,j=argc>2?atoi(argv[2]):2;int lo=argc>3?atoi(argv[3]):0,hi=argc>4?atoi(argv[4]):10000;assert(1<=i&&i<j&&j<4);int mod=setup();cerr<<"mod lower="<<mod<<" exponent pair="<<i<<","<<j<<"\n";
 vector<int>E{0};for(int k=0;k<80;k++)E.push_back(ex[82*k]);sort(E.begin(),E.end());vector<int>Ep;for(int x:E)if(x&&x==canon(x))Ep.push_back(x);assert(Ep.size()==40);
 // Four ground-basis elements of E, from primitive E generator.
 vector<int> basis{1,ex[82],ex[164],ex[246]};assert(frank(basis)==4);
 // Ratio classes modulo PGL(2,3). Enumerate all linear fractional transforms.
 vector<int> rs;bool seen[Q]={};int ground_deg4=0;
 for(int r:E)if(r&&power(r,9)!=r){ground_deg4++;if(seen[r])continue;rs.push_back(r);for(int a=0;a<3;a++)for(int b=0;b<3;b++)for(int c=0;c<3;c++)for(int d=0;d<3;d++)if((a*d-b*c)%3!=0){int den=add(c,mul(d,r));assert(den);int v=mul(add(a,mul(b,r)),inv(den));seen[v]=true;}}
 assert(ground_deg4==72&&rs.size()==3);cerr<<"ratios:";for(int r:rs)cerr<<" "<<r;cerr<<"\n";
 // omega coefficient normalized by x -> a*x, a in E*, and ambient diagonal scaling.
 int g=std::gcd(pw[j]-pw[i],80),step=82*g;vector<int> oms;for(int k=0;k<step;k++)if(k%82)oms.push_back(ex[k]);assert(oms.size()==size_t(step-g));
 cerr<<"omega orbits="<<oms.size()<<"\n";
 vector<vector<uint16_t>> xy(Ep.size(),vector<uint16_t>(Q));for(size_t a=0;a<Ep.size();a++)for(int y=0;y<Q;y++)xy[a][y]=mul(Ep[a],y);
 vector<uint64_t> pass(41);uint64_t total=0,partial=0,full=0,rankchecks=0;auto start=chrono::steady_clock::now();
 for(int oi=lo;oi<min(hi,int(oms.size()));oi++){
  int om=oms[oi];auto f=[&](int x){return add(power(x,pw[i]),mul(om,power(x,pw[j])));};
  vector<Pair> sb;for(int x:basis)sb.push_back({x,f(x)});
  vector<Pair> dirs;for(int x:Ep)dirs.push_back({x,f(x)});
  for(int r:rs){
   vector<int> dp{1,r,add(1,r),sub(1,r)};vector<vector<uint8_t>> good(40,vector<uint8_t>(Q,1));
   for(int a=0;a<40;a++){
    vector<int> z;for(Pair v:sb){int d=det(dirs[a],v);z.push_back(d);z.push_back(mul(r,d));}assert(frank(z)==6);
    // Select any six independent vectors, then enumerate their F_3-span.
    vector<int> bz;for(int d:z){auto tmp=bz;tmp.push_back(d);if(frank(tmp)>int(bz.size()))bz.push_back(d);}assert(bz.size()==6);auto sp=span(bz);assert(sp.size()==729);
    for(int lam:dp){int t=inv(lam);for(int d:sp)good[a][mul(t,d)]=0;}
   }
   for(int b:Ep){int x5=mul(b,om);vector<int> off(40);for(int a=0;a<40;a++)off[a]=neg[mul(x5,dirs[a].y)];
    for(int y=0;y<Q;y++){total++;int a=0;for(;a<40;a++){int d=add(xy[a][y],off[a]);if(!good[a][d])break;pass[a]++;}if(a<40)continue;partial++;
     Pair v5{x5,y};vector<Pair> all=sb;all.push_back(v5);bool valid=true;
     for(int x:E){Pair u=pa(v5,{x,f(x)});vector<int> z;for(Pair v:sb){int d=det(u,v);z.push_back(d);z.push_back(mul(r,d));}rankchecks++;if(frank(z)!=8){valid=false;break;}}
     if(valid){full++;cout<<"WITNESS "<<i<<" "<<j<<" omega "<<om<<" ratio "<<r<<" s5 "<<x5<<" "<<y<<"\n";for(Pair v:all)cout<<v.x<<","<<v.y<<" ";cout<<"\n";cout.flush();}
    }
   }
  }
  if((oi-lo+1)%25==0)cerr<<"completed omega "<<oi+1<<" total "<<total<<" partial "<<partial<<" full "<<full<<"\n";
 }
 cout<<"SUMMARY "<<i<<" "<<j<<" range "<<lo<<" "<<min(hi,int(oms.size()))<<" total "<<total<<" partial "<<partial<<" full "<<full<<" rankchecks "<<rankchecks<<"\n";cout<<"PASS_COUNTS";for(int a=0;a<40;a++)cout<<" "<<pass[a];cout<<"\n";cerr<<"seconds "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";
}
