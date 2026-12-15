// Exact five-mark numerical-exterior joint gate; see five_long_repeat67.py.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <numeric>
#include <sstream>
#include <string>
#include <vector>
using namespace std;using I=__int128_t;using A=array<int,5>;using P=array<I,32>;I F[30];
I parse(string s){I x=0;assert(!s.empty());for(char c:s){assert(c>='0'&&c<='9');x=x*10+c-'0';}return x;}
struct T{int h,d,s,m;I cut;bool bad=false;array<vector<P>,32> caps;};
struct Solver{
 vector<int>ks;vector<T> ts;int C,B;array<int,3>js,rank;A tp;array<int,3>bits;vector<vector<array<int,3>>>opts;vector<array<int,3>>pat;vector<I>marg;I den=1;long long np=0,ne=0,nc=0;
 int idx(A a){int r=0;for(int x:a)r=r*B+x;return r;}
 void genopt(int k,int i,int lo,array<int,3>a,vector<array<int,3>>&o){if(i==3){o.push_back(a);return;}for(int p=lo;p<k-1;p++){a[i]=p;genopt(k,i+1,p,a,o);}}
 void one(){
  ++np;vector<P>w(C);fill(marg.begin(),marg.end(),0);
  for(int c=0;c<C;c++)for(int s=0;s<32;s++){
   vector<int>pos;for(int i=0;i<5;i++)if(s>>i&1)pos.push_back(pat[c][rank[tp[i]]]);sort(pos.begin(),pos.end());if(adjacent_find(pos.begin(),pos.end())!=pos.end()){w[c][s]=0;continue;}
   I d=1;int p=-1;for(int x:pos){d*=F[x-p-1];p=x;}d*=F[ks[c]-p-1];assert(F[ks[c]]%d==0);w[c][s]=F[ks[c]]/d;
  }
  for(int a=1;a<=C;a++)for(int b=1;b<=C;b++)for(int c=1;c<=C;c++)for(int d=1;d<=C;d++)for(int e=1;e<=C;e++){
   A v{a,b,c,d,e};int ms[16]={};for(int i=0;i<5;i++)ms[v[i]-1]|=1<<i;I n=1;for(int j=0;j<C;j++)n*=w[j][ms[j]];if(!n)continue;for(int s=0;s<32;s++){A fix{};for(int i=0;i<5;i++)if(s>>i&1)fix[i]=v[i];marg[idx(fix)]+=n;}
  }
  bool any=false;for(auto&t:ts)if(!t.bad&&marg[0]>t.cut*den)any=true;if(!any)return;
  for(int a=0;a<=C;a++)for(int b=0;b<=C;b++)for(int c=0;c<=C;c++){
   array<int,3>v{a,b,c};int avail=0;for(int t=0;t<3;t++)if(v[t])avail|=bits[t];bool relevant=false;for(auto&t:ts)if(!t.bad&&marg[0]>t.cut*den&&!t.caps[avail].empty())relevant=true;if(!relevant)continue;
   bool valid=true;unsigned forbidden[3]={};for(int t=0;t<3;t++)if(v[t]){int i=v[t]-1,p=pat[i][rank[t]];for(int u=0;u<3;u++)if(rank[u]<rank[t]&&pat[i][rank[u]]==p){if(v[u]==v[t]){valid=false;break;}forbidden[u]|=1u<<i;}if(!valid)break;}if(!valid)continue;
   ++ne;P z{};I tot=0;
   for(int U=0;U<8;U++){
    int s=0,g=1;bool ok=true;for(int t=0;t<3;t++)if(U>>t&1){if(!v[t]){ok=false;break;}s|=bits[t]&-bits[t];g*=js[t];}if(!ok)continue;
    int xs[5][20],ns[5];bool neg[5][20];for(int i=0;i<5;i++){int t=tp[i];ns[i]=1;neg[i][0]=false;if(s>>i&1)xs[i][0]=v[t];else{xs[i][0]=0;unsigned bad=forbidden[t];if(v[t])bad|=1u<<(v[t]-1);for(int c=0;c<C;c++)if(bad>>c&1){xs[i][ns[i]]=c+1;neg[i][ns[i]++]=true;}}}
    I sum=0;for(int a=0;a<ns[0];a++)for(int b=0;b<ns[1];b++)for(int c=0;c<ns[2];c++)for(int d=0;d<ns[3];d++)for(int e=0;e<ns[4];e++){I n=marg[idx(A{xs[0][a],xs[1][b],xs[2][c],xs[3][d],xs[4][e]})];if(neg[0][a]^neg[1][b]^neg[2][c]^neg[3][d]^neg[4][e])sum-=n;else sum+=n;}assert(sum>=0);z[s]=g*sum;tot+=z[s];
   }
   for(auto&t:ts)if(!t.bad&&tot>t.cut*den)for(auto&cap:t.caps[avail]){I n=0;for(int s=0;s<32;s++)n+=min(z[s],cap[s]);++nc;if(n>t.cut*den){t.bad=true;break;}}
  }
 }
 void go(int i){if(i==C){one();return;}for(auto a:opts[i]){pat[i]=a;go(i+1);}}
 void run(int H,vector<int>k){ks=k;C=ks.size();B=C+1;assert(C>0&&C<=15&&accumulate(ks.begin(),ks.end(),0)<=17);js=H==4?array<int,3>{2,2,1}:array<int,3>{3,1,1};int i=0;for(int t=0;t<3;t++){bits[t]=0;for(int j=0;j<js[t];j++){tp[i]=t;bits[t]|=1<<i++;}}int size=1;for(int j=0;j<5;j++)size*=B;marg.resize(size);opts.resize(C);pat.resize(C);for(int c=0;c<C;c++){den*=F[ks[c]];genopt(ks[c],0,0,{},opts[c]);}rank={0,1,2};do{go(0);}while(next_permutation(rank.begin(),rank.end()));}
};
int main(int argc,char**argv){assert(argc==5);F[0]=1;for(int i=1;i<30;i++)F[i]=F[i-1]*i;int H=atoi(argv[1]);assert(H==4||H==6);ifstream in(argv[2]);assert(in);long long nv=0;map<vector<int>,map<array<int,4>,T>>all;string l;while(getline(in,l)){istringstream ss(l);string sh;int h,d,s,m,A;assert(bool(ss>>sh>>h>>d>>s>>m>>A));assert(h>=12&&h<=14&&d==2&&s==3&&m>=2&&m<=10&&A>=0&&A<32);replace(sh.begin(),sh.end(),',',' ');istringstream p(sh);vector<int>ks;int k;while(p>>k)ks.push_back(k);assert(is_sorted(ks.begin(),ks.end())&&accumulate(ks.begin(),ks.end(),0)<=h+5-d);auto&t=all[ks][{h,d,s,m}];t.h=h;t.d=d;t.s=s;t.m=m;t.cut=F[h]/F[h-d];P cap;for(I&x:cap){string a;assert(bool(ss>>a));x=parse(a);}string extra;assert(!(ss>>extra));t.caps[A].push_back(cap);++nv;}long long np=0,ne=0,nc=0;int nt=0,nb=0;for(auto&[ks,tt]:all){Solver s;for(auto&[hd,t]:tt)s.ts.push_back(t);s.run(H,ks);for(auto&t:s.ts){nt++;if(t.bad){nb++;cout<<t.h<<" "<<t.d<<" "<<t.s<<" "<<t.m<<" ";for(int k:ks)cout<<k<<",";cout<<"\n";}}np+=s.np;ne+=s.ne;nc+=s.nc;cerr<<"shape ";for(int k:ks)cerr<<k<<",";cerr<<" patterns="<<s.np<<" bad="<<count_if(s.ts.begin(),s.ts.end(),[](auto&t){return t.bad;})<<"/"<<s.ts.size()<<"\n";}cerr<<"H="<<H<<" targets="<<nt<<" shapes="<<all.size()<<" maps="<<np<<" ext="<<ne<<" compares="<<nc<<" bad="<<nb<<"\n";assert(nt==atoi(argv[3])&&nv==atoll(argv[4])&&nb==0);}
