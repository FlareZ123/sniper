#include <bits/stdc++.h>
using namespace std; using U=uint64_t;
struct Solver{
 array<int,3> n;int maxd; array<U,3> full; vector<U> rows[3][64]; vector<long long> wrows[3][64]; long long w[3][64]={}; long long nodes=0,limit; bool aborted=false;
 Solver(array<int,3> lens,long long lim):n(lens),limit(lim){maxd=*max_element(n.begin(),n.end())-1; long long sums[3]={}; for(int l=0;l<3;l++) for(int x=1;x<=n[l];x++){long long z=(x-1)*(n[l]-x); w[l][x-1]=z*z;sums[l]+=z*z;} long long common=1;for(int l=0;l<3;l++)common=std::lcm(common,sums[l]);for(int l=0;l<3;l++)for(int x=0;x<n[l];x++)w[l][x]*=common/sums[l];for(int l=0;l<3;l++){full[l]=(U(1)<<n[l])-1;for(int d=2;d<n[l];d++)for(int a=1;a<=min(d,n[l]-d);a++){U m=0;for(int x=a;x<=n[l];x+=d)m|=U(1)<<(x-1);rows[l][d].push_back(m);long long z=0;for(int x=a;x<=n[l];x+=d)z+=w[l][x-1];wrows[l][d].push_back(z);}}}
 U reverse(U v,int len){U x=0;for(int i=0;i<len;i++)if((v>>i)&1)x|=U(1)<<(len-1-i);return x;}
 bool dfs(int d,array<U,3> mask){if(++nodes>limit){aborted=true;return true;}if(mask==full)return true; if(d>maxd)return false;
 int rem[3],need[8]={},cap[8]={};long long wneed[8]={},wcap[8]={},wr[3]={};U unionmask[3]={};for(int l=0;l<3;l++)rem[l]=__builtin_popcountll(full[l]^mask[l]);for(int l=0;l<3;l++)for(int x=0;x<n[l];x++)if(!(mask[l]>>x&1))wr[l]+=w[l][x];for(int s=1;s<8;s++)for(int l=0;l<3;l++)if(s>>l&1){need[s]+=rem[l];wneed[s]+=wr[l];}
 for(int e=d;e<=maxd;e++){int best[3]={};long long bw[3]={};for(int l=0;l<3;l++){for(size_t i=0;i<rows[l][e].size();i++){U r=rows[l][e][i];if(!(r&mask[l])){best[l]=max(best[l],__builtin_popcountll(r));bw[l]=max(bw[l],wrows[l][e][i]);unionmask[l]|=r;}}}for(int s=1;s<8;s++){int b=0;long long z=0;for(int l=0;l<3;l++)if(s>>l&1){b=max(b,best[l]);z=max(z,bw[l]);}cap[s]+=b;wcap[s]+=z;}}
 for(int l=0;l<3;l++)if((unionmask[l]|mask[l])!=full[l])return false;for(int s=1;s<8;s++)if(cap[s]<need[s]||wcap[s]<wneed[s])return false;
 for(int l=0;l<3;l++){
   bool redundant=false;for(int j=0;j<l;j++)if(n[j]==n[l]&&mask[j]==mask[l])redundant=true;if(redundant)continue;
   for(U r:rows[l][d])if(!(r&mask[l])){if(mask[l]==reverse(mask[l],n[l]) && r>reverse(r,n[l]))continue;auto next=mask;next[l]|=r;if(dfs(d+1,next))return true;}
 }
 return dfs(d+1,mask);
 }
};
int main(int argc,char**argv){if(argc!=5)return 2;int a=atoi(argv[1]),b=atoi(argv[2]),c=atoi(argv[3]);long long limit=atoll(argv[4]);if(a<3||a>b||b>c||c>44||c-a>1||limit<1)return 2;Solver s({a,b,c},limit);bool yes=s.dfs(2,{0,0,0});cout<<a<<","<<b<<","<<c<<" "<<(s.aborted?"UNKNOWN":yes?"YES":"NO")<<" "<<s.nodes<<endl;}
