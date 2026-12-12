// Exact bounded integer enumeration for the simultaneous two-threshold marked-cut class.
// Generate matrices with marked_cut67.py; compile without -DNDEBUG.
#include <array>
#include <vector>
#include <algorithm>
#include <fstream>
#include <iostream>
#include <numeric>
#include <cassert>
#include <cstdint>
#include <map>
using namespace std;
using R=array<int,21>;using A=array<int,5>;using H=array<int,11>;
vector<R> rows[8];vector<int>endat[13];array<int,7> T4={1,3,5,6,5,3,1},H4{};
H T5={1,4,9,15,20,22,20,15,9,4,1};vector<int>T[8];array<int,13>p{},ord={0,1,6,2,4,7,3,5,8,12,10,9,11};array<int,13>sum4{};int off4=0;
uint64_t nodes=0,n4=0,n5=0,n6=0,n7=0;ofstream out;
struct Group{A coef;int mean;vector<R>rs;};vector<Group>groups;
int eval(const R&r){int z=r[20];for(int j=0;j<13;j++)z+=r[j]*p[j];return z;}
int floordiv(int a,int b){assert(b>0);int q=a/b;if(a<0&&a%b)q--;return q;}
int ceildiv(int a,int b){return -floordiv(-a,b);}
struct GInfo{int lo,hi;vector<H>hs;vector<char>ok;};
int evalextra(const R&r,const A&x,int U,int R0){return eval(r)+r[13]*x[0]+r[14]*x[1]+r[15]*x[2]+r[16]*x[3]+r[17]*U+r[18]*R0+r[19]*x[4];}
bool checkn(int n,const A&x,int U,int R0){array<int,22>H{};int mx=n*(n-1)/2;for(auto&r:rows[n]){int z=evalextra(r,x,U,R0);if(z<0||z>mx||++H[z]>T[n][z])return false;}return true;}
void extend6(const A&x,int U){n5++;if(!checkn(6,x,U,0))return;n6++;if(!checkn(7,x,U,0))return;n7++;for(int q:p)out<<q<<' ';out<<x[0]<<' '<<x[1]<<' '<<x[2]<<' '<<x[3]<<' '<<U<<' '<<0<<' '<<x[4]<<'\n';}
void enum5(A L,A U,const vector<int>&lo,const vector<int>&hi,const vector<GInfo>&info,int C){
 for(int it=0;it<4;it++){bool ch=0;for(int j=0;j<(int)groups.size();j++){auto c=groups[j].coef;for(int i=0;i<5;i++)if(c[i]){int mn=0,mx=0;for(int k=0;k<5;k++)if(k!=i){mn+=c[k]*(c[k]>0?L[k]:U[k]);mx+=c[k]*(c[k]>0?U[k]:L[k]);}int l=lo[j]-mx,r=hi[j]-mn,a=c[i];if(a<0){a=-a;swap(l,r);l=-l;r=-r;}int x=max(L[i],ceildiv(l,a)),y=min(U[i],floordiv(r,a));if(x>y)return;ch|=(x!=L[i]||y!=U[i]);L[i]=x;U[i]=y;}}if(!ch)break;}
 int i=-1,span=100000;for(int k=0;k<5;k++){assert(L[k]>=-1020&&U[k]<=1020);if(L[k]<U[k]&&U[k]-L[k]<span){span=U[k]-L[k];i=k;}}
 H h{};for(int j=0;j<(int)groups.size();j++){auto c=groups[j].coef;int v=0;bool fixed=1;for(int k=0;k<5;k++)if(c[k]){if(L[k]!=U[k]){fixed=0;break;}v+=c[k]*L[k];}if(!fixed)continue;auto&g=info[j];if(v<g.lo||v>g.hi||!g.ok[v-g.lo])return;auto&z=g.hs[v-g.lo];for(int k=0;k<11;k++){h[k]+=z[k];if(h[k]>T5[k])return;}}
 if(i<0){extend6(L,C+L[0]-L[1]-L[2]);return;}
 int l=L[i],u=U[i];for(int x=l;x<=u;x++){L[i]=U[i]=x;enum5(L,U,lo,hi,info,C);}
}
void extend(){n4++;int sum=0;vector<vector<int>>V(groups.size());for(int j=0;j<(int)groups.size();j++)for(auto&r:groups[j].rs){int z=eval(r);sum+=z;V[j].push_back(z);}if((600-sum)%60)return;int C=(600-sum)/60;vector<GInfo>info;info.reserve(groups.size());
 vector<int> lo,hi;
 for(int j=0;j<(int)groups.size();j++){auto&v=V[j];for(int&z:v)z+=groups[j].mean*C;auto mm=minmax_element(v.begin(),v.end());int low=-*mm.first,high=10-*mm.second;if(low>high)return;GInfo g{low,high};g.hs.resize(high-low+1);g.ok.resize(high-low+1);for(int s=low;s<=high;s++){bool good=1;auto&h=g.hs[s-low];for(int z:v)if(++h[z+s]>T5[z+s]){good=0;break;}g.ok[s-low]=good;}int l=low,r=high;while(l<=r&&!g.ok[l-low])l++;while(r>=l&&!g.ok[r-low])r--;if(l>r)return;lo.push_back(l);hi.push_back(r);info.push_back(move(g));}
 A L{-1020,-1020,-1020,-1020,-1020},U{1020,1020,1020,1020,1020};
 for(int j=0;j<(int)groups.size();j++){auto c=groups[j].coef;int i=-1;for(int z=0;z<5;z++)if(c[z]){if(i!=-1){i=-2;break;}i=z;}if(i<0)continue;int a=c[i],l=lo[j],r=hi[j];if(a<0){a=-a;swap(l,r);l=-l;r=-r;}L[i]=max(L[i],ceildiv(l,a));U[i]=min(U[i],floordiv(r,a));if(L[i]>U[i])return;}
 enum5(L,U,lo,hi,info,C);
}
void dfs(int j,int start,int stop){nodes++;if(j==13){extend();return;}int i=ord[j],lo=(j==0?start:0),hi=(j==0?stop:6);int s=off4;for(int z=0;z<j;z++)s+=sum4[ord[z]]*p[ord[z]];int mn=0,mx=0;for(int z=j+1;z<13;z++){int a=sum4[ord[z]];mn+=min(0,6*a);mx+=max(0,6*a);}for(int x=lo;x<=hi;x++){if(s+sum4[i]*x+mn>72||s+sum4[i]*x+mx<72)continue;p[i]=x;int done[24],cnt=0;bool ok=1;for(int z:endat[j]){auto&r=rows[4][z];int v=eval(r);if(v<0||v>6||H4[v]>=T4[v]){ok=0;break;}H4[v]++;done[cnt++]=v;}if(ok)dfs(j+1,start,stop);for(int z=0;z<cnt;z++)H4[done[z]]--;}}
int census(int argc,char**argv){int a=argc>1?atoi(argv[1]):0,b=argc>2?atoi(argv[2]):6;ifstream f("twocut67.dat");int r,d;f>>r>>d;assert(r==13&&d==7);for(int i=0,j;i<13;i++)f>>j;for(int n=4;n<=7;n++){int k,N;f>>k>>N;assert(k==n);rows[n].resize(N);for(auto&r:rows[n]){for(int&v:r)f>>v;assert(!r[18]);}}for(int k=0;k<24;k++){auto&r=rows[4][k];int j=12;while(j>0&&!r[ord[j]])j--;endat[j].push_back(k);for(int z=0;z<13;z++)sum4[z]+=r[z];off4+=r[20];for(int z=13;z<20;z++)assert(!r[z]);}T[0]={1};for(int n=1;n<=7;n++){T[n].resize(n*(n-1)/2+1);for(int i=0;i<(int)T[n-1].size();i++)for(int j=0;j<n;j++)T[n][i+j]+=T[n-1][i];}
 map<array<int,7>,vector<R>>G;int sums[7]{};for(auto&r:rows[5]){array<int,7>c{};for(int j=0;j<7;j++){c[j]=r[13+j];sums[j]+=c[j];}assert(!c[5]);G[c].push_back(r);}assert((array<int,7>{sums[0],sums[1],sums[2],sums[3],sums[4],sums[5],sums[6]}==array<int,7>{-60,60,60,0,60,0,0}));for(auto&[c,rs]:G){groups.push_back({{c[0]+c[4],c[1]-c[4],c[2]-c[4],c[3],c[6]},c[4],rs});}sort(groups.begin(),groups.end(),[](auto&a,auto&b){return a.rs.size()>b.rs.size();});out.open("twocut_surv67_"+to_string(a)+"_"+to_string(b)+".txt");dfs(0,a,b);cerr<<"partition "<<a<<":"<<b<<" nodes "<<nodes<<" S4 "<<n4<<" S5 classes "<<n5<<" S6 "<<n6<<" S7 "<<n7<<"\n";return 0;}
constexpr int PIV[]={0,6,1,7,8,10,2,3,25,4,19,5,18,26,24,12,36,9,28,13,14,22,15,43,17,42,37,40,27,39,21,20,31,30};
int typ(int a,int b,int c){int r=(a>b)+(a>c),s=(b>a)+(b>c);return 2*r+s-(s>r);}
int mak(const vector<int>&w){int m=0,n=w.size();for(int i=0;i<n-1;i++)if(w[i]>w[i+1]){m++;for(int j=0;j<i;j++)m+=w[j]<w[i+1];for(int j=i+2;j<n;j++)m+=w[j]<w[i];}return m;}
array<int,50> ft(const vector<int>&w){array<int,50> f{};int n=w.size();auto add=[&](int o,int i,int j,int k){f[o+typ(w[i],w[j],w[k])]++;};add(0,0,1,2);add(6,n-3,n-2,n-1);for(int j=1;j<n-3;j++)add(12,j,j+1,j+2);for(int j=1;j<n-1;j++)add(18,0,j,n-1);for(int j=2;j<n;j++){add(24,0,1,j);add(30,0,j-1,j);}for(int j=0;j<n-2;j++){add(36,j,n-2,n-1);add(42,j,j+1,n-1);}f[48+(w[0]>w.back())]=1;return f;}
int literal(const vector<int>&w,const array<int,20>&p){int n=w.size(),m=n-2,A=0,D=0,x=1,a0=w[0],d0=w.back();vector<int>v(w.begin()+1,w.end()-1);for(int y:v){A+=y<a0;D+=y<d0;x+=y<v[0];}int hD=v[0]>d0,HD=0,LD=0,JD=v.back()<d0,HA=0,des=0;for(int z=0;z<m-1;z++){int a=v[z],b=v[z+1];hD+=a<d0&&d0<b;HD+=a>b&&b>d0;LD+=d0>a&&a>b;HA+=a>b&&b>a0;des+=a>b;}
 auto [a,b,c,d,e,f,g,h,i,j,k,l,t,s,H,L,C,U,R0,V]=p;
 int G=0;switch(typ(a0,v[0],d0)){
 case 0:case 1:G=a-2*k+h+j+H-L+d-2*l-e-g+2*t-1+(k+l-t)*m+(-h+b+e)*A+c*D+f*x-(typ(a0,v[0],d0)==0?f:0);break;
 case 2:G=a-2*k+k*m+b*A+c*D+j*x;break;
 case 3:G=d-2*l+l*m+e*A+i*D+f*x;break;
 case 4:G=-j+s-H+g-2*t+t*m+h*A+i*D+j*x;break;
 case 5:G=g-2*t+t*m+h*A+i*D+j*x;break;
 }
 return mak(v)+G+s*hD+H*HD+L*LD+(C+U*m-D)*JD+R0*(1+des)+V*(HA+D*JD);
}
void verify(){array<array<int,21>,34>Q{};ifstream in("marked_cut_projection67.dat");for(auto&r:Q)for(int&v:r)in>>v;assert(in);long long checks=0;
 for(int n=4;n<=9;n++){vector<int>w(n);iota(w.begin(),w.end(),1);long long ct=0;do{auto f=ft(w);array<int,21>y{};y[20]=mak(w);for(int j=0;j<34;j++)for(int k=0;k<21;k++)y[k]+=f[PIV[j]]*Q[j][k];array<int,20>p{};int b=literal(w,p);assert(y[20]==b);for(int j=0;j<20;j++){p[j]=1;assert(literal(w,p)-b==y[j]);p[j]=0;}ct+=21;}while(next_permutation(w.begin(),w.end()));checks+=ct;cerr<<"S"<<n<<" projection equalities "<<ct<<" PASS\n";}assert(checks==8591184);cerr<<"all-order projection bridge PASS "<<checks<<"\n";}
int main(int argc,char**argv){if(argc>1&&string(argv[1])=="verify"){verify();return 0;}return census(argc,argv);}
