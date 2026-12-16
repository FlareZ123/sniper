// Exploratory exact-arithmetic annealer for a bipartite 9x15 graph.
// Each D vertex is represented by a 9-bit neighborhood mask in C.
// The objective is the L1 norm of q[12..15] in I_G=(1+3x^2+x^4)Q,
// where q_k=i_k-3q_{k-2}-q_{k-4}. This is a heuristic search only.
#include <bits/stdc++.h>
using namespace std;
static long long C[16][16];
static int popc[512];
struct State { int A[15], rd[9], cd[15], u[512]; long long p[16], q[16]; long long score; };
long long objective(const long long p[16], long long qout[16]) {
  for(int k=0;k<16;k++) qout[k]=p[k]-(k>=2?3*qout[k-2]:0)-(k>=4?qout[k-4]:0);
  long long z=0; for(int k=12;k<16;k++) z+=llabs(qout[k]); return z;
}
void rebuild(State &s) {
  fill(s.rd,s.rd+9,0); fill(s.cd,s.cd+15,0); fill(s.u,s.u+512,0); fill(s.p,s.p+16,0);
  for(int j=0;j<15;j++) for(int i=0;i<9;i++) if(s.A[j]>>i&1) s.rd[i]++,s.cd[j]++;
  for(int S=0;S<512;S++) { int u=0; for(int j=0;j<15;j++) if(s.A[j]&S) u++; s.u[S]=u; int ss=popc[S]; for(int k=ss;k<=15;k++) s.p[k]+=C[15-u][k-ss]; }
  s.score=objective(s.p,s.q);
}
int main(int argc,char**argv){
  for(int n=0;n<16;n++){C[n][0]=1;for(int k=1;k<=n;k++)C[n][k]=C[n-1][k-1]+C[n-1][k];}
  for(int s=0;s<512;s++)popc[s]=__builtin_popcount((unsigned)s);
  long long steps=argc>1?atoll(argv[1]):3000000; int restarts=argc>2?atoi(argv[2]):20;
  mt19937_64 rng(20261214);
  long long globalBest=LLONG_MAX; State best{};
  for(int rep=0;rep<restarts;rep++){
    State s{};
    do { for(int j=0;j<15;j++){s.A[j]=0;for(int i=0;i<9;i++)if((rng()%100)<43)s.A[j]|=1<<i;} rebuild(s); }
    while(*min_element(s.rd,s.rd+9)<2 || *min_element(s.cd,s.cd+15)<2);
    State localBest=s;
    for(long long it=0;it<steps;it++){
      int j=rng()%15,i=rng()%9; bool on=(s.A[j]>>i)&1;
      if((on && (s.rd[i]<=2 || s.cd[j]<=2)) || (!on && (s.rd[i]>=13 || s.cd[j]>=8))) continue;
      int oldA=s.A[j], newA=oldA^(1<<i);
      long long np[16]; copy(s.p,s.p+16,np);
      vector<pair<int,int>> changes; changes.reserve(256);
      for(int S=0;S<512;S++){
        bool h0=(oldA&S)!=0,h1=(newA&S)!=0;
        if(h0==h1) continue;
        int un=s.u[S]+(h1?1:-1), ss=popc[S]; changes.push_back({S,un});
        for(int k=ss;k<=15;k++) np[k]+=C[15-un][k-ss]-C[15-s.u[S]][k-ss];
      }
      long long nq[16]; long long ns=objective(np,nq);
      double frac=(double)it/(double)steps;
      double temp=1800.0*(1.0-frac)*(1.0-frac)+0.05;
      long long diff=ns-s.score;
      bool accept=diff<=0 || (double)(rng()%1000000)/1000000.0 < exp(-(double)diff/temp);
      if(accept){
        s.A[j]=newA; s.rd[i]+=on?-1:1; s.cd[j]+=on?-1:1;
        for(auto [S,un]:changes)s.u[S]=un;
        copy(np,np+16,s.p); copy(nq,nq+16,s.q); s.score=ns;
        if(s.score<localBest.score)localBest=s;
        if(s.score<globalBest){globalBest=s.score;best=s; cerr<<"best "<<globalBest<<" rep "<<rep<<" it "<<it<<" masks "; for(int z=0;z<15;z++) cerr<<s.A[z]<<","; cerr<<"\n";}
        if(s.score==0){cout<<"FOUND\n";for(int j=0;j<15;j++)cout<<s.A[j]<<" ";cout<<"\n";for(int k=0;k<=15;k++)cout<<s.p[k]<<" ";cout<<"\n";for(int k=0;k<=15;k++)cout<<s.q[k]<<" ";cout<<"\n";return 0;}
      }
    }
    cerr<<"rep "<<rep<<" local "<<localBest.score<<" global "<<globalBest<<"\n";
  }
  cout<<"BEST "<<globalBest<<"\n";for(int j=0;j<15;j++)cout<<best.A[j]<<" ";cout<<"\n";
  for(int k=0;k<=15;k++)cout<<best.p[k]<<" ";cout<<"\n";
  for(int k=0;k<=15;k++)cout<<best.q[k]<<" ";cout<<"\n";
}
