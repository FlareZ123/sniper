// Agent 19: all 2x2 matrices, exact trace-profile census via stabilizer weights.
// Supports q=2,3,4,5 (GF(4)=GF(2)[z]/(z^2+z+1)), tuple length 1,2,3.
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <vector>
using namespace std;
int q;int ad[5][5],mu[5][5],ng[5];
using M=array<int,4>;using Mask=array<uint64_t,2>;
int add(int a,int b){return ad[a][b];}int mul(int a,int b){return mu[a][b];}
int sub(int a,int b){return add(a,ng[b]);}
M mm(M a,M b){return {add(mul(a[0],b[0]),mul(a[1],b[2])),add(mul(a[0],b[1]),mul(a[1],b[3])),add(mul(a[2],b[0]),mul(a[3],b[2])),add(mul(a[2],b[1]),mul(a[3],b[3]))};}
int tr(M a){return add(a[0],a[3]);}int dt(M a){return sub(mul(a[0],a[3]),mul(a[1],a[2]));}
uint64_t pw(uint64_t a,int n){uint64_t v=1;while(n--)v*=a;return v;}
int id(M a){return ((a[0]*q+a[1])*q+a[2])*q+a[3];}
int main(int argc,char**argv){
 q=argc>1?stoi(argv[1]):4;int m=argc>2?stoi(argv[2]):3;assert(q>=2&&q<=5&&m>=1&&m<=3);
 for(int a=0;a<q;a++)for(int b=0;b<q;b++){
   if(q!=4){ad[a][b]=(a+b)%q;mu[a][b]=a*b%q;}
   else{ad[a][b]=a^b;int t=0;for(int i=0;i<2;i++)if(b>>i&1)t^=a<<i;if(t&4)t^=7;mu[a][b]=t;}
 }
 for(int a=0;a<q;a++)for(int b=0;b<q;b++)if(!add(a,b))ng[a]=b;
 vector<M> v,g;int n=pw(q,4);
 for(int a=0;a<q;a++)for(int b=0;b<q;b++)for(int c=0;c<q;c++)for(int d=0;d<q;d++){
   M x={a,b,c,d};assert(id(x)==(int)v.size());v.push_back(x);if(!dt(x))continue;
   int i=0;while(!x[i])i++;if(x[i]==1)g.push_back(x);
 }
 int h=g.size();assert(h==q*(q*q-1)&&h<=128);
 vector<Mask> fixed(n);vector<int>T(n),D(n);
 for(int i=0;i<n;i++){T[i]=tr(v[i]);D[i]=dt(v[i]);for(int j=0;j<h;j++)if(mm(v[i],g[j])==mm(g[j],v[i]))fixed[i][j/64]|=1ULL<<(j%64);}
 vector<int> B(n*n),Prod(n*n);
 for(int i=0;i<n;i++)for(int j=0;j<n;j++){M x=mm(v[i],v[j]);Prod[i*n+j]=id(x);B[i*n+j]=tr(x);}
 int digits=2*m+m*(m-1)/2+(m==3);vector<uint64_t> w(pw(q,digits));
 map<int,uint64_t> rawByOrbit;uint64_t rawZero=0,all=0;
 auto acc=[&](uint64_t key,Mask mask){int s=__builtin_popcountll(mask[0])+__builtin_popcountll(mask[1]);assert(s>0&&h%s==0);w[key]+=s;rawByOrbit[h/s]++;all++;rawZero+=(key==0);};
 auto key1=[&](int i){return (q%2==0&&T[i]==0)?0:T[i]*q+D[i];};
 if(m==1)for(int i=0;i<n;i++)acc(key1(i),fixed[i]);
 if(m>=2)for(int i=0;i<n;i++)for(int j=0;j<n;j++){
   Mask ij={fixed[i][0]&fixed[j][0],fixed[i][1]&fixed[j][1]};int b=B[i*n+j];
   int prefix=((T[i]*q+D[i])*q+T[j])*q+D[j];
   if(m==2){int key=(q%2==0&&!T[i]&&!T[j]&&!b)?0:prefix*q+b;acc(key,ij);continue;}
   int ab=Prod[i*n+j];
   for(int k=0;k<n;k++){
      Mask ijk={ij[0]&fixed[k][0],ij[1]&fixed[k][1]};int c=B[i*n+k],d=B[j*n+k];
      int key=(q%2==0&&!T[i]&&!T[j]&&!T[k]&&!b&&!c&&!d)?0:((((prefix*q+T[k])*q+D[k])*q+b)*q+c)*q*q+d*q+B[ab*n+k];
      assert(key>=0&&(size_t)key<w.size());acc(key,ijk);
   }
 }
 assert(all==pw(n,m));uint64_t P=(pw(q,m)-1)/(q-1),Pprev=(pw(q,m-1)-1)/(q-1),Q=pw(q,m);
 uint64_t orbits=0,profiles=0,max=0,maxCount=0;map<uint64_t,uint64_t> hist;
 for(auto s:w)if(s){assert(s%h==0);uint64_t f=s/h;orbits+=f;profiles++;hist[f]++;if(f>max){max=f;maxCount=1;}else if(f==max)maxCount++;}
 uint64_t N=(pw(q,4*m)+(h-1)*pw(q,2*m))/h;
 uint64_t expectedProfiles=N-pw(q,2*m-1)*P-(q%2==0?Q-1:0);
 uint64_t expectedMax=(q%2==0?Q:1)*(1+P),expectedMaxCount=(q%2==0?1:Q);
 assert(N==orbits&&expectedProfiles==profiles&&expectedMax==max&&expectedMaxCount==maxCount&&w[0]/h==max);
 map<uint64_t,uint64_t> expectedHist;
 expectedHist[expectedMax]=expectedMaxCount;expectedHist[1+2*Pprev]+=Q*(Q-1)/2;
 expectedHist[1]+=profiles-expectedMaxCount-Q*(Q-1)/2;
 for(auto it=expectedHist.begin();it!=expectedHist.end();){if(!it->second)it=expectedHist.erase(it);else++it;}
 assert(hist==expectedHist);
 cout<<"q="<<q<<" m="<<m<<" raw="<<all<<" orbits="<<orbits<<" profiles="<<profiles<<" maximum="<<max<<" max_count="<<maxCount<<" zero_raw="<<rawZero<<"\nfiber_hist";
 for(auto [f,c]:hist)cout<<" ("<<f<<","<<c<<")";cout<<"\n";
 uint64_t ss=0;for(auto [s,c]:rawByOrbit){assert(c%s==0);ss+=c/s;}assert(ss==orbits);
}
