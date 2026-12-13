#include <algorithm>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <set>
#include <vector>
using namespace std;
struct Result { int mu=0, maxgap=0, xmu=0,hmu=0,xgap=0,hgap=0; uint64_t gaps=0; long long cells=0; };
// Literal membership, literal additive atom tests, then exact length-set DP.
Result run(int m,int k,int s,int H,int X){
    vector<char> gam(X+H*s+1); gam[0]=1;
    for(int x=1;x<(int)gam.size();x++)for(int a=m;a<=m+k&&a<=x;a++)if(gam[x-a]){gam[x]=1;break;}
    vector<vector<uint64_t>> L(X+1,vector<uint64_t>(H+1)); vector<vector<int>> atomX(H+1); Result out;
    for(int x=1;x<=X;x++){if(!gam[x])continue; for(int h=1;h<=H&&gam[x+h*s];h++){
        uint64_t val=0; for(int ah=1;ah<h;ah++)for(int ax:atomX[ah]){if(ax>=x)break; val|=L[x-ax][h-ah]<<1;}
        if(!val){val=2;atomX[h].push_back(x);} L[x][h]=val;out.cells++;
        int mi=__builtin_ctzll(val); if(mi>out.mu){out.mu=mi;out.xmu=x;out.hmu=h;}
        for(int prev=-1;val;val&=val-1){int l=__builtin_ctzll(val);if(prev>=0){int d=l-prev;out.gaps|=1ull<<d;if(d>out.maxgap){out.maxgap=d;out.xgap=x;out.hgap=h;}}prev=l;}
    }}return out;
}
// Exact candidate invariants for p odd and deficit (a*p-2)*g.
int main(int argc,char**argv){
    int P=argc>1?atoi(argv[1]):7,Gmax=argc>2?atoi(argv[2]):1,Amax=argc>3?atoi(argv[3]):2,Tmax=argc>4?atoi(argv[4]):14;
    int onlyP=argc>5?atoi(argv[5]):0,onlyA=argc>6?atoi(argv[6]):0,onlyRev=argc>7?atoi(argv[7]):-1,onlyU=argc>8?atoi(argv[8]):-1;
    long long profiles=0,cells=0,reverse=0,small=0,excMu=0,excG=0,blocked=0,excC=0;
    for(int p=5;p<=P;p+=2){if(onlyP&&p!=onlyP)continue;int jh=(p+1)/2;
      for(int g=1;g<=Gmax;g++)for(int a=1;a<=Amax;a++){if(onlyA&&a!=onlyA)continue;
        int k=p*g,d=(a*p-2)*g,D=a*p-2;
        for(int rev=0;rev<=1;rev++)for(int u=0;u<=1;u++){
          if((onlyRev>=0&&rev!=onlyRev)||(onlyU>=0&&u!=onlyU))continue;
          int b=d+k*(u+rev);
          set<int> es{0,(g-1)/2,g/2,(g+1)/2,g,(3*g-1)/2,3*g/2,2*g,3*g,b-1};
          for(int T=2;T<=Tmax;T++)for(int E:es)if(E>=0&&E<b){
            int M=T*b+1+E,W=M+(rev?-k:k),m=rev?W:M,s=rev?(u+1)*M-b:u*M+b,S=W-d*T-k;
            if(m<=k||S<=0)continue;
            int r=T/p,t=T%p;
            bool chi=S+E<=g,chiG=chi&&b>=3*g+S,chiLow=S+E<=3*g&&b>=g+S;
            int mu,G,c;
            if(T<=jh-3){mu=T+1;G=T;c=T+2;}
            else if(T==jh-2){mu=T+1;G=max(1,T-int(chiG));c=T+2;}
            else if(T==jh-1){mu=jh-int(chi);G=max(1,jh-1-int(chiLow));c=jh+1-int(S<=g);}
            else {mu=r+jh-1+(t>=jh-1)-(t==jh-1&&chi);G=max(jh-1,r+jh-3+(t>=jh-2)-(t==jh-2&&chiG));c=max(jh+1,r+jh-1+(t>=jh-2));}
            int H=T+2*p+4;if(H>=63){cerr<<"height too large\n";return 2;}
            int X=M*((d*(T+4)+k-1)/k+4*a+5);
            auto cover=[&](int v){
              int B=0,q=0;
              if(v<T){int lo=M-(v+1)*b,hi=M-1-v*b;B=lo;while(B<=hi&&(k-(B+d*v)%k)%k>2*g)++B;if(B>hi)abort();q=(B+d*v+k-1)/k+2*a;}
              else {int rg=(2*(v+2)%p)*g;if(v==jh-2||v%p==jh-2)rg=g;else if(v==jh-1)rg=3*g;B=min(E,rg);q=(d*(v+2)+B+k-1)/k+2;}
              X=max(X,q*M+(rev?-B:B));
            };
            for(int v=2;v<=min(T,jh-1);v++)cover(v);
            for(int j=1;p*j+jh-2<=T;j++)cover(p*j+jh-2);
            auto z=run(m,k,s,H,X);profiles++;cells+=z.cells;reverse+=rev;small+=(a==1);
            excMu+=chi&&t==jh-1;excG+=chiG&&t==jh-2;blocked+=chi&&!chiG&&t==jh-2;excC+=(c>G+2);
            uint64_t want=(1ull<<(G+1))-2;
            if(z.mu!=mu||z.gaps!=want){cerr<<"FAIL p="<<p<<" g="<<g<<" a="<<a<<" T="<<T<<" rev="<<rev<<" u="<<u<<" E="<<E<<" S="<<S<<" mu "<<z.mu<<" vs "<<mu<<" gap "<<z.maxgap<<" vs "<<G<<" gaps="<<z.gaps<<" want="<<want<<" witness="<<z.xmu<<","<<z.hmu<<" / "<<z.xgap<<","<<z.hgap<<" predicted c="<<c<<"\n";return 1;}
          }
        }
      }
    }
    cout<<"PASS profiles="<<profiles<<" cells="<<cells<<" reverse="<<reverse<<" small="<<small<<" mu_exceptions="<<excMu<<" gap_exceptions="<<excG<<" blocked="<<blocked<<" catenary_separations="<<excC<<"\n";
    return 0;
}
