#include <bits/stdc++.h>
using namespace std;
struct Result{int mu=0,md=0;uint64_t gaps=0;int xmu=0,hmu=0,xgap=0,hgap=0;long long cells=0;};
Result run(int m,int k,int s,int H,int X){vector<char> gam(X+H*s+1);gam[0]=1;for(int x=1;x<(int)gam.size();x++)for(int a=m;a<=m+k&&a<=x;a++)if(gam[x-a]){gam[x]=1;break;}
 vector<vector<uint64_t>> L(X+1,vector<uint64_t>(H+1));vector<vector<int>> atomX(H+1);Result out;
 for(int x=1;x<=X;x++){if(!gam[x])continue;for(int h=1;h<=H&&gam[x+h*s];h++){uint64_t val=0;for(int ah=1;ah<h;ah++)for(int ax:atomX[ah]){if(ax>=x)break;val|=L[x-ax][h-ah]<<1;}if(!val){val=2;atomX[h].push_back(x);}L[x][h]=val;out.cells++;int mi=__builtin_ctzll(val);if(mi>out.mu){out.mu=mi;out.xmu=x;out.hmu=h;}for(int prev=-1;val;val&=val-1){int l=__builtin_ctzll(val);if(prev>=0){int d=l-prev;out.gaps|=1ull<<d;if(d>out.md){out.md=d;out.xgap=x;out.hgap=h;}}prev=l;}}}
 return out;}
int main(int argc,char** argv){int Pmax=argc>1?atoi(argv[1]):7,Gmax=argc>2?atoi(argv[2]):2,Amax=argc>3?atoi(argv[3]):2,Tmax=argc>4?atoi(argv[4]):14;long long cells=0,profiles=0,exc=0,reverse=0;
 for(int p=3;p<=Pmax;p++)for(int g=1;g<=Gmax;g++)for(int a=1;a<=Amax;a++)for(int T=2;T<=Tmax;T++)for(int rev=0;rev<=1;rev++)for(int u=0;u<=1;u++){int k=p*g,d=(a*p-1)*g,b=d+k*(u+rev);set<int> es{0,(g-1)/2,g/2,(g+1)/2,g,b-1};for(int E:es)if(E<b){int M=T*b+1+E,W=M+(rev?-k:k),m=rev?W:M,s=rev?(u+1)*M-b:u*M+b,S=W-d*T-k;bool chi=S+E<=g;int mu=T<=p-2?T+1:(T+1)/p+p-1,G=T<=p-2?T:(T==p-1&&chi?p-2:max(p-1,(T+2)/p+p-3));int H=T+2*p+3,X=M*((d*(T+3)+k-1)/k+3*a+3);
 auto cover=[&](int v){int B=0;if(v<T){int lo=M-(v+1)*b,hi=M-1-v*b;B=lo;while(B<=hi&&(k-(B+d*v)%k)%k>g)B++;if(B>hi)abort();}int q=(B+d*v+k-1)/k+2*a;X=max(X,q*M+(rev?-B:B));};
 for(int v=1;v<=min(T,p-2);v++)cover(v);for(int j=1;p*j-2<=T;j++)cover(p*j-2);
 X=max(X,((p+1)*a)*M+g);auto r=run(m,k,s,H,X);profiles++;cells+=r.cells;exc+=chi&&T==p-1;reverse+=rev;uint64_t want=(1ull<<(G+1))-2;if(r.mu!=mu||r.gaps!=want){cerr<<"FAIL p="<<p<<" g="<<g<<" a="<<a<<" T="<<T<<" rev="<<rev<<" u="<<u<<" E="<<E<<" S="<<S<<" mu "<<r.mu<<" vs "<<mu<<" gap "<<r.md<<" vs "<<G<<" gaps="<<r.gaps<<" want="<<want<<" witness="<<r.xmu<<","<<r.hmu<<" / "<<r.xgap<<","<<r.hgap<<endl;return 1;}}}
 cout<<"PASS profiles="<<profiles<<" cells="<<cells<<" exceptional="<<exc<<" reverse="<<reverse<<endl;
}
