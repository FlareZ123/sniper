// Exact relaxation: minimize total pair-collision contributions over degree and residue profiles.
#include <algorithm>
#include <array>
#include <iostream>
#include <vector>
using namespace std;const int INF=100000000;
int p[9][65][9];int minp[65][9];
int main(){for(auto &a:p)for(auto &b:a)for(int &x:b)x=INF;p[0][0][0]=0;for(int k=0;k<8;k++)for(int s=0;s<=8*k;s++)for(int o=0;o<=k;o++)if(p[k][s][o]<INF)for(int d=0;d<=8;d++)p[k+1][s+d][o+d%2]=min(p[k+1][s+d][o+d%2],p[k][s][o]+d*(d-1)/2);for(int s=0;s<=64;s++)for(int o=0;o<=8;o++){minp[s][o]=p[8][s][o];if(o)minp[s][o]=min(minp[s][o],minp[s][o-1]);}
 int m,l,a,b,bv;while(cin>>m>>l>>a>>b>>bv){array<int,9> deg;for(int &d:deg)cin>>d;int E=7*a+b-210,F=4*b+a-120,fv=3*bv+l-36,r=3*a-10*l,frem=3*F-fv,Ev=6*l+a+bv-84;int pv=0;for(int d:deg)pv+=d*(d-1)/2;
 vector<vector<int>> dp(r+1,vector<int>(frem+1,INF));dp[0][0]=0;
 for(int delta:deg){vector<vector<int>> nd(r+1,vector<int>(frem+1,INF));vector<array<int,3>> choices;
  for(int d=0;d<=r&&l+d<=36;d++){int ax=l+d;int s=2*ax-delta;if(s<0||s>64)continue;for(int fx=max(delta%2,d==0?fv:0);fx<=F&&fx<=frem;fx++){if((ax-fx)%3)continue;int bx=(36-ax+fx)/3;if(bx<0||bx>b)continue;int Ex=6*ax+a+bx-84;if(Ex<0||Ex>E)continue;int br=(8-delta+1)/2;if(br>bx||br>bv)continue;int Er=5*delta+l+ax+br-28;if(Er>min(Ev,Ex))continue; // actual b_R >= br, so actual E_R is no smaller
    int pc=delta*(delta-1)/2+minp[s][min(8,2*fx-delta%2)];if(pc<INF)choices.push_back({d,fx,pc});}}
  for(int du=0;du<=r;du++)for(int fu=0;fu<=frem;fu++)if(dp[du][fu]<INF)for(auto c:choices){int dn=du+c[0],fn=fu+c[1];if(dn<=r&&fn<=frem)nd[dn][fn]=min(nd[dn][fn],dp[du][fu]+c[2]);}dp=move(nd);
 }
 int result=dp[r][frem]>=INF?INF:pv+dp[r][frem];cout<<m<<' '<<l<<' '<<a<<' '<<b<<' '<<bv;for(int d:deg)cout<<' '<<d;cout<<' '<<result<<'\n';
 }
}
