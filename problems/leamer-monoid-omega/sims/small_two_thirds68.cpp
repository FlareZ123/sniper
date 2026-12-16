#include <bits/stdc++.h>
using namespace std;
struct Result{int mu=0,md=0;uint64_t gaps=0;int xmu=0,hmu=0,xgap=0,hgap=0;long long cells=0;};
Result run(int m,int k,int s,int H,int X){vector<char> gam(X+H*s+1);gam[0]=1;for(int x=1;x<(int)gam.size();x++)for(int a=m;a<=m+k&&a<=x;a++)if(gam[x-a]){gam[x]=1;break;}
 vector<vector<uint64_t>> L(X+1,vector<uint64_t>(H+1));vector<vector<int>> atomX(H+1);Result out;
 for(int x=1;x<=X;x++){if(!gam[x])continue;for(int h=1;h<=H&&gam[x+h*s];h++){uint64_t val=0;for(int ah=1;ah<h;ah++)for(int ax:atomX[ah]){if(ax>=x)break;val|=L[x-ax][h-ah]<<1;}if(!val){val=2;atomX[h].push_back(x);}L[x][h]=val;out.cells++;int mi=__builtin_ctzll(val);if(mi>out.mu){out.mu=mi;out.xmu=x;out.hmu=h;}for(int prev=-1;val;val&=val-1){int l=__builtin_ctzll(val);if(prev>=0){int d=l-prev;out.gaps|=1ull<<d;if(d>out.md){out.md=d;out.xgap=x;out.hgap=h;}}prev=l;}}}
 return out;}
int main(int argc,char** argv){int gmax=argc>1?atoi(argv[1]):4,Tmax=argc>2?atoi(argv[2]):12;long long cells=0,profiles=0,exc=0,reverse=0;
 for(int g=1;g<=gmax;g++)for(int T=2;T<=Tmax;T++)for(int rev=0;rev<=1;rev++)for(int u=0;u<=1;u++){int k=3*g,d=2*g,b=d+k*(u+rev);for(int E=0;E<b;E++){int M=T*b+1+E,W=M+(rev?-k:k),m=rev?W:M,s=rev?(u+1)*M-b:u*M+b,S=W-d*T-k;bool chi=S+E<=g;int mu=(T+1)/3+2,G=T==2?2-chi:max(2,(T+2)/3);int H=T+8,X=M*((d*(T+3)+k-1)/k+7);auto r=run(m,k,s,H,X);profiles++;cells+=r.cells;exc+=chi;reverse+=rev;uint64_t want=(1ull<<(G+1))-2;if(r.mu!=mu||r.gaps!=want){cerr<<"FAIL "<<g<<' '<<T<<' '<<u<<' '<<rev<<' '<<E<<" mu "<<r.mu<<" vs "<<mu<<" gap "<<r.md<<" vs "<<G<<endl;return 1;}}}
 cout<<"PASS profiles="<<profiles<<" cells="<<cells<<" exceptional="<<exc<<" reverse="<<reverse<<endl;
}
