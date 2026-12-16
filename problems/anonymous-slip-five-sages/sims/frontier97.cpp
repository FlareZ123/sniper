// Reproduce the no-high-anchor residual from A47's exact enumeration and selectors.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdio>
#include <cstdlib>
#include <iostream>
#include <tuple>
#include <vector>
using namespace std; using A=array<int,3>; using ull=unsigned long long;
vector<A>T; A m; int Ucap[21],ord[21],pref[22],S[11],N[11];
ull cs=0,ms=0,gs=0,profiles=0,maxD=0;
ull simple=0,high=0,lo[4]={},pure=0,near=0,doub=0,remain=0;
ull choose(int n,int k){if(k<0||k>n)return 0;ull a=1;for(int j=1;j<=k;j++)a=a*(n-j+1)/j;return a;}
void test(){ull id=profiles++;
 for(int c=0;c<3;c++)if(m[c]<11){simple++;return;}
 int pur=0;for(int i=0;i<11;i++){int nonzero=(T[S[i]][0]>0)+(T[S[i]][1]>0)+(T[S[i]][2]>0);if(nonzero==1){pur+=N[i];if(N[i]>12){simple++;return;}}if(nonzero==2&&N[i]>15){simple++;return;}}
 if(pur>17){simple++;return;}
 for(int c=0;c<3;c++){int z=0,k=0;for(int i=0;i<11;i++)if(!T[S[i]][c]){z++;k=max(k,N[i]);}if(z==1&&k>12){simple++;return;}}
 for(int c=0;c<3;c++)for(int i=0;i<11;i++)if(!T[S[i]][c]&&N[i]>=14){high++;return;}
 tuple<ull,int,int,int,int,int> low{~0ull,99,99,99,99,99};bool has=false;
 for(int c=0;c<3;c++){int z=0,pur=0;for(int i=0;i<11;i++)if(T[S[i]][c]==0){z++;pur+=*max_element(T[S[i]].begin(),T[S[i]].end())==5;}for(int i=0;i<11;i++)if(!T[S[i]][c]){int eff=z-(pur==2&&*max_element(T[S[i]].begin(),T[S[i]].end())!=5);int k=N[i],d=100-5*k-m[c];assert(d>=0);ull orb=0;if(k==13&&eff==2)orb=1291;if(k==12&&eff==1)orb=487;if(k==11&&eff==1)orb=37785;if(k==13&&eff==3)orb=1000000;if(!orb)continue;has=true;low=min(low,tuple{orb*choose(100-5*k,d),-k,eff,d,c,i});}}
 if(has){auto[score,kk,z,d,c,i]=low;int k=-kk;int j=k==13&&z==2?0:k==12&&z==1?1:k==11&&z==1?2:3;lo[j]++;if(j!=3)return;}
 if(id==4424||id==4425||id==88897||id==89389||id==89450||id==96439||id==97032||id==97141){doub++;return;}
 if(!has){tuple<ull,int,int,int,int> pur{~0ull,99,99,99,99};bool p=false;for(int i=0;i<11;i++){int c=max_element(T[S[i]].begin(),T[S[i]].end())-T[S[i]].begin();if(T[S[i]][c]!=5)continue;int k=N[i],d=m[c]-5*k;assert(d>=0);if(k>8||d>4)continue;ull est=choose(120,k)/240*choose(100-5*k,d);p=true;pur=min(pur,tuple{est,k,d,c,i});}if(p){pure++;return;}
 tuple<long double,int,int,int,int,int> ne{1e100L,99,99,99,99,99};bool q=false;for(int i=0;i<11;i++)for(int c=0;c<3;c++){int a=T[S[i]][c];if(a<3||a>4)continue;int k=N[i],d=m[c]-a*k;assert(d>=0);if(k>12||d>3)continue;long double est=choose(120,k)/240.L*choose(100-5*k,d);for(int j=0;j<k;j++)est*=choose(5,a);q=true;ne=min(ne,tuple{est,-a,k,d,c,i});}if(q){auto[est,aa,k,d,c,i]=ne;if(aa==-4&&d==0&&(k==4||k==5)){near++;return;}}}
 remain++;printf("%llu",id);for(int a:m)printf(" %d",a);for(int a:S)printf(" %d",a);for(int a:N)printf(" %d",a);puts("");
}
void dfs(int i,int D,A d){if(i==10){int s=S[i];if(D<Ucap[s]&&d==A{D*T[s][0],D*T[s][1],D*T[s][2]}){N[i]=Ucap[s]-D;test();}return;}
 int s=S[i],hi=min(D,Ucap[s]-1);for(int c=0;c<3;c++)if(T[s][c])hi=min(hi,d[c]/T[s][c]);
 for(int z=0;z<=hi;z++){int rem=D-z;A dd={d[0]-z*T[s][0],d[1]-z*T[s][1],d[2]-z*T[s][2]};bool ok=true;for(int c=0;c<3;c++){int l=5,u=0;for(int j=i+1;j<11;j++){l=min(l,T[S[j]][c]);u=max(u,T[S[j]][c]);}if(dd[c]<l*rem||dd[c]>u*rem){ok=false;break;}}if(!ok)continue;N[i]=Ucap[s]-z;dfs(i+1,rem,dd);}}
void support(int i,int n,int w,A b){int need=11-n;if(!need){cs++;if(b[0]<6*m[0]||b[1]<6*m[1]||b[2]<6*m[2])return;ms++;int D=w-120;assert(D>=0);maxD=max(maxD,ull(D));ull old=profiles;dfs(0,D,{b[0]-6*m[0],b[1]-6*m[1],b[2]-6*m[2]});gs+=profiles>old;return;}if(i+need>21||w+pref[i+need]-pref[i]<120)return;for(int j=i;j<=21-need;j++){int t=ord[j];if(Ucap[t]==0||w+pref[j+need]-pref[j]<120)break;S[n]=t;support(j+1,n+1,w+Ucap[t],{b[0]+T[t][0]*Ucap[t],b[1]+T[t][1]*Ucap[t],b[2]+T[t][2]*Ucap[t]});}}
int main(){for(int a=0;a<6;a++)for(int b=0;b<6-a;b++)T.push_back({a,b,5-a-b});int triples=0;for(int a=0;a<=33;a++)for(int b=a;b<=(100-a)/2;b++){m={a,b,100-a-b};triples++;for(int t=0;t<21;t++){Ucap[t]=120;for(int c=0;c<3;c++)if(T[t][c])Ucap[t]=min(Ucap[t],m[c]/T[t][c]);ord[t]=t;}sort(ord,ord+21,[](int a,int b){return Ucap[a]>Ucap[b]||(Ucap[a]==Ucap[b]&&a<b);});pref[0]=0;for(int i=0;i<21;i++)pref[i+1]=pref[i]+Ucap[ord[i]];support(0,0,0,{0,0,0});}assert(triples==884&&cs==1650867&&ms==56445&&gs==39947&&profiles==3254548);cerr<<"profiles="<<profiles<<" simple="<<simple<<" high="<<high<<" lo=";for(auto a:lo)cerr<<a<<",";cerr<<" pure="<<pure<<" near="<<near<<" double="<<doub<<" remain="<<remain<<endl;assert(remain==1671158);}
