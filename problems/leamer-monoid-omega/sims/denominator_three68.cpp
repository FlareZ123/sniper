#include <bits/stdc++.h>
using namespace std;
struct Result{int mu=0,md=0;uint64_t gaps=0;int xmu=0,hmu=0,xgap=0,hgap=0;long long cells=0;};
Result run(int m,int k,int s,int H,int X){vector<char> gam(X+H*s+1);gam[0]=1;for(int x=1;x<(int)gam.size();x++)for(int a=m;a<=m+k&&a<=x;a++)if(gam[x-a]){gam[x]=1;break;}
 vector<vector<uint64_t>> L(X+1,vector<uint64_t>(H+1));vector<vector<int>> atomX(H+1);Result out;
 for(int x=1;x<=X;x++){if(!gam[x])continue;for(int h=1;h<=H&&gam[x+h*s];h++){uint64_t val=0;for(int ah=1;ah<h;ah++)for(int ax:atomX[ah]){if(ax>=x)break;val|=L[x-ax][h-ah]<<1;}if(!val){val=2;atomX[h].push_back(x);}L[x][h]=val;out.cells++;int mi=__builtin_ctzll(val);if(mi>out.mu){out.mu=mi;out.xmu=x;out.hmu=h;}for(int prev=-1;val;val&=val-1){int l=__builtin_ctzll(val);if(prev>=0){int d=l-prev;out.gaps|=1ull<<d;if(d>out.md){out.md=d;out.xgap=x;out.hgap=h;}}prev=l;}}}
 return out;}
int main(int argc,char** argv){int gmax=argc>1?atoi(argv[1]):2,Dmax=argc>2?atoi(argv[2]):8,Tmax=argc>3?atoi(argv[3]):7;long long cells=0,profiles=0,exceptions=0,reverse=0;
 for(int g=1;g<=gmax;g++)for(int D=4;D<=Dmax;D++)if(D%3)for(int T=2;T<=Tmax;T++)for(int rev=0;rev<=1;rev++)for(int u=0;u<=1;u++){int k=3*g,d=D*g,b=d+k*(u+rev);set<int> es{0,(g-1)/2,g/2,(g+1)/2,g,b-1};for(int E:es)if(E<b){int M=T*b+1+E,W=M+(rev?-k:k),m=rev?W:M,s=rev?(u+1)*M-b:u*M+b,S=W-d*T-k;bool chi=S+E<=g;int mu=D%3==1?(T+2)/3+1-(chi&&T%3==1):(T+1)/3+2;int gap=D%3==1?max(1,T/3-(chi&&T%3==0)):(T==2?2-chi:max(2,(T+2)/3));int H=T+4,X=M*((d*(T+2)+k-1)/k+3);auto r=run(m,k,s,H,X);profiles++;cells+=r.cells;exceptions+=chi;reverse+=rev;uint64_t expected=(1ull<<(gap+1))-2;if(r.mu!=mu||r.gaps!=expected){cerr<<"FAIL "<<g<<' '<<D<<' '<<T<<' '<<rev<<' '<<u<<' '<<E<<" m "<<m<<" s "<<s<<" S "<<S<<" mu "<<r.mu<<" vs "<<mu<<" gap "<<r.md<<" vs "<<gap<<" gaps "<<r.gaps<<" vs "<<expected<<" mu witness "<<r.xmu<<' '<<r.hmu<<" gap witness "<<r.xgap<<' '<<r.hgap<<endl;return 1;}}}
 cout<<"PASS profiles="<<profiles<<" cells="<<cells<<" exceptional="<<exceptions<<" reverse="<<reverse<<endl;
}
