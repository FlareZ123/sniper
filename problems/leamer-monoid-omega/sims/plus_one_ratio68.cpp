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
int main(int argc,char**argv){
    int Pmax=argc>1?atoi(argv[1]):6,Gmax=argc>2?atoi(argv[2]):1,Amax=argc>3?atoi(argv[3]):1,Tmax=argc>4?atoi(argv[4]):10;
    int onlyP=argc>5?atoi(argv[5]):0, onlyU=argc>6?atoi(argv[6]):-1;
    long long profiles=0,cells=0,excMu=0,excG=0,blockedG=0,reverses=0;
    for(int p=3;p<=Pmax;p++){if(onlyP&&p!=onlyP)continue;for(int g=1;g<=Gmax;g++)for(int a=1;a<=Amax;a++)for(int T=2;T<=Tmax;T++)for(int rev=0;rev<=1;rev++)for(int u=0;u<=1;u++){
        if(onlyU>=0&&u!=onlyU)continue;
        int k=p*g,d=(a*p+1)*g,b=d+k*(u+rev),D=a*p+1;
        set<int> es{0,(g-1)/2,g/2,(g+1)/2,g,(p-2)*g/2,((p-2)*g-1)/2,b-1};
        for(int E:es)if(E>=0&&E<b){
            int M=T*b+1+E,W=M+(rev?-k:k),m=rev?W:M,s=rev?(u+1)*M-b:u*M+b,S=W-d*T-k;
            if(m<=k||S<=0)abort();
            int r=T/p,t=T%p,C=(p-2)*g;
            bool chi=S+E<=C, chiG=chi&&b>=k+S;
            int mu=(T+p-1)/p+1-(chi&&t==1),G=max(1,r-(chiG&&t==0));
            int H=T+2*p+3; if(H>=63){cerr<<"height too large\n";return 2;}
            // Include the global candidate witnesses, plus a bounded extra diagnostic margin.
            int X=M*((d*(T+3)+k-1)/k+3*a+5);
            for(int j=1;p*j<=T;j++){
                int v=p*j,B=0;
                if(v<T){int lo=M-(v+1)*b;B=((lo+k-1)/k)*k; if(B>M-1-v*b)abort();}
                else if(!chi)B=min(E,C);
                int q=(v<T?(B+d*v+k-1)/k+2*(a+1):j*D+2*(a+1));
                X=max(X,q*M+(rev?-B:B));
            }
            auto z=run(m,k,s,H,X);profiles++;cells+=z.cells;reverses+=rev;excMu+=chi&&t==1;excG+=chiG&&t==0;blockedG+=chi&&!chiG&&t==0;
            uint64_t want=(1ull<<(G+1))-2;
            if(z.mu!=mu||z.gaps!=want){cerr<<"FAIL p="<<p<<" g="<<g<<" a="<<a<<" T="<<T<<" rev="<<rev<<" u="<<u<<" E="<<E<<" S="<<S<<" mu "<<z.mu<<" vs "<<mu<<" gap "<<z.maxgap<<" vs "<<G<<" gaps="<<z.gaps<<" want="<<want<<" witness="<<z.xmu<<","<<z.hmu<<" / "<<z.xgap<<","<<z.hgap<<"\n";return 1;}
        }
    }}
    cout<<"PASS profiles="<<profiles<<" cells="<<cells<<" mu_exceptions="<<excMu<<" gap_exceptions="<<excG<<" blocked_gap_exceptions="<<blockedG<<" reverse="<<reverses<<"\n";
}
