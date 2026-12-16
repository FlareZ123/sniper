#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <vector>
using namespace std;
using ll=long long;
const int MAXP=19,MAXR=11;
int p,r,m,b,a;
int pw[MAXP][MAXP],iv[MAXP],bin[MAXP][MAXP];
int H[2][MAXP][MAXR+1],HN[2][MAXP][MAXR+1];
int F[2][MAXP][MAXR+1],F0H[2][MAXP][MAXR+1],F0HN[2][MAXP][MAXR+1];
int neg[MAXP],pos[MAXP],mom[MAXP],nm[MAXP],tar[2][MAXP];
ll nminor=0,ncanon=0,nleaf=0,nlift=0,nmod=0,nexact=0,ndfs=0;
set<vector<int>> us,ss;
ll C(int n,int k){if(k<0||k>n)return 0;ll c=1;for(int i=1;i<=k;i++)c=c*(n-i+1)/i;return c;}
int mod(ll x){x%=p;return x<0?x+p:x;}
void setup(){
 for(int x=0;x<p;x++){pw[x][0]=1;for(int k=1;k<p;k++)pw[x][k]=pw[x][k-1]*x%p;}
 for(int x=1;x<p;x++)for(int y=1;y<p;y++)if(x*y%p==1)iv[x]=y;
 for(int k=0;k<p;k++)for(int l=0;l<=k;l++)bin[k][l]=C(k,l)%p;
 for(int s=0;s<2;s++){
  for(int k=0;k<=r;k++){ll v=0;for(int t=0;t<=k;t++)v+=C(b,t)*C(a,k-t)*(s&&t%2?-1:1);F[s][0][k]=mod(v);}
  for(int k=1;k<p;k++){
   for(int l=1;l<=r;l++){H[s][k][l]=mod((l%2?1:-1)*pw[l%p][k-1]);HN[s][k][l]=mod(H[s][k][l]*(s&&l%2?-1:1));}
   for(int z=0;z<=r;z++){ll v=0,w=0;for(int l=1;l<=z;l++){v+=F[s][0][z-l]*H[s][k][l];w+=F[s][0][z-l]*HN[s][k][l];}F0H[s][k][z]=mod(v);F0HN[s][k][z]=mod(w);}
  }
  for(int k=0;k<p;k++)tar[s][k]=0;
 }
 tar[0][p-1]=mod(-C(m,r)/p);
 cerr<<"free moments:";for(int k=1;k<p;k++)if(!F0H[0][k][r]&&!F0H[1][k][r])cerr<<" "<<k;cerr<<"\n";
}
vector<int> canon_scalar(const vector<int>& v){vector<int> best=v,w(p);for(int x=1;x<p;x++)for(int t=0;t<p;t++){for(int y=0;y<p;y++)w[(x*y+t)%p]=v[y];if(w<best)best=w;}return best;}
bool exact(){
 int d=2*p;ll f[MAXR+1][2*MAXP]={};f[0][0]=1;
 int count=0;
 for(int s=0;s<2;s++)for(int x=0;x<p;x++)for(int t=0;t<(s?neg[x]:pos[x]);t++){
   int y=x+(x%2!=s?p:0);count++;
   for(int k=min(r,count);k>=1;k--)for(int z=0;z<d;z++)f[k][z]+=f[k-1][(z-y+d)%d];
 }
 ll target=C(m,r)/d;for(int y=0;y<d;y++)if(f[r][y]!=target)return false;return true;
}
void emit(){
 nlift++;
 if(!exact())return;
 nexact++;
 vector<int> v(p),w(2*p);for(int x=0;x<p;x++){v[x]=pos[x]+neg[x];w[x]=pos[x];w[p+x]=neg[x];}
 us.insert(canon_scalar(v));ss.insert(w);
}
void lift(int rem,int x){if(rem==0){emit();return;}if(x==p)return;for(int k=0;k<=rem;k++){pos[x]+=k*p;lift(rem-k,x+1);pos[x]-=k*p;}}
void finish(){
 nleaf++;
 int sum=0;
 for(int x=0;x<p;x++){ll v=a;for(int k=0;k<p;k++)v-=pw[x][p-1-k]*mom[k];pos[x]=mod(v);sum+=pos[x];}
 if(sum>a||(a-sum)%p)return;
 nmod++;
 for(int k=0;k<p;k++){int v=0;for(int x=0;x<p;x++)v=mod(v+pos[x]*pw[x][k]);assert(v==mom[k]);}
 lift((a-sum)/p,0);
}
void solve(int k){
 ndfs++;
 if(k==p){finish();return;}
 int base[2][MAXR+1]={};
 for(int s=0;s<2;s++){
  ll v[MAXR+1]={};
  for(int l=1;l<k;l++){
   int h[MAXR+1];h[0]=0;for(int z=1;z<=r;z++)h[z]=mod(H[s][l][z]*mom[l]+HN[s][l][z]*nm[l])*bin[k-1][l-1];
   for(int z=1;z<=r;z++)for(int t=1;t<=z;t++)v[z]+=F[s][k-l][z-t]*h[t];
  }
  for(int z=0;z<=r;z++)base[s][z]=mod(v[z]+F0HN[s][k][z]*nm[k]);
 }
 int val=-1;
 for(int s=0;s<2;s++){
  int t=mod(tar[s][k]-base[s][r]),c=F0H[s][k][r];
  if(!c){if(t)return;}
  else{int v=t*iv[c]%p;if(val>=0&&val!=v)return;val=v;}
 }
 for(int v=val<0?0:val;v<(val<0?p:val+1);v++){
  mom[k]=v;
  for(int s=0;s<2;s++)for(int z=0;z<=r;z++)F[s][k][z]=mod(base[s][z]+F0H[s][k][z]*v);
  solve(k+1);
 }
}
void minor_done(){
 nminor++;
 for(int u=2;u<p;u++){
   bool smaller=false;for(int x=0;x<p;x++){int v=neg[x*iv[u]%p];if(v!=neg[x]){smaller=v<neg[x];break;}}
   if(smaller)return;
 }
 ncanon++;
 nm[0]=b%p;mom[0]=a%p;
 for(int k=1;k<p;k++){ll v=0;for(int x=0;x<p;x++)v+=neg[x]*pw[x][k];nm[k]=mod(v);}
 assert(nm[1]==0);
 solve(1);
}
void minor(int x,int rem,int sum){
 if(x==p-1){neg[x]=rem;if(mod(sum+x*rem)==0)minor_done();return;}
 for(int k=0;k<=rem;k++){neg[x]=k;minor(x+1,rem-k,mod(sum+x*k));}
}
int main(int argc,char**argv){
 m=argc>1?stoi(argv[1]):22;r=m/2;p=argc>2?stoi(argv[2]):19;b=argc>3?stoi(argv[3]):7;a=m-b;
 assert(p<=MAXP&&r<=MAXR&&b<p&&b>0&&C(m,r)%(2*p)==0);
 setup();minor(0,b,0);
 cout<<"m="<<m<<" r="<<r<<" p="<<p<<" b="<<b<<" centered="<<nminor<<" affine="<<ncanon<<" nodes="<<ndfs<<" leaves="<<nleaf<<" valid residues="<<nmod<<" lifts="<<nlift<<" exact="<<nexact<<" unsigned orbits="<<us.size()<<"\n";
 for(auto&v:us){for(int x:v)cout<<x<<",";cout<<"\n";}
 cout<<"SIGNED\n";for(auto&v:ss){for(int x:v)cout<<x<<",";cout<<"\n";}
}
