#include <algorithm>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
#include <array>
#include <chrono>
using namespace std;
using U=uint64_t;
struct Clause { U pos,neg; }; // forbidden conjunction: all pos=1, all neg=0
struct Census {
  int n,t,full,ei[12][12]{},x[12]{};
  vector<pair<int,int>> edges;
  vector<vector<int>> whites;
  vector<Clause> cs;
  U req,ban,free_mask;
  unsigned long long patterns=0,models=0,survivors=0,nodes=0,learned=0;
  int pc(U u){return __builtin_popcountll(u);}
  void learn(U p,U q){
    if((p&ban)||(q&req))return;
    p&=free_mask;q&=free_mask;
    for(auto c:cs)if((c.pos&~p)==0&&(c.neg&~q)==0)return;
    for(size_t i=0;i<cs.size();){
      if((p&~cs[i].pos)==0&&(q&~cs[i].neg)==0){cs[i]=cs.back();cs.pop_back();}
      else ++i;
    }
    cs.push_back({p,q});learned++;
  }
  bool closes(const int* adj,int W,int keep,U& p,U& q){
    p=q=0;
    while(W){
      int B=keep^W,forced=0,source=-1;
      while(B){
        int v=__builtin_ctz((unsigned)B); B&=B-1;
        int w=adj[v]&W;
        if(w && !(w&(w-1))){forced=w;source=v;break;}
      }
      if(!forced)return false;
      int y=__builtin_ctz((unsigned)forced);p|=U(1)<<ei[source][y];
      W^=forced;
      int tmp=W;
      while(tmp){int v=__builtin_ctz((unsigned)tmp);tmp&=tmp-1;q|=U(1)<<ei[source][v];}
    }
    return true;
  }
  bool test(U mask){
    int adj[12]{};
    for(int k=0;k<(int)edges.size();k++)if(mask>>k&1){auto [a,b]=edges[k];adj[a]|=1<<b;adj[b]|=1<<a;}
    bool good=true;
    for(int d=0;d<n;d++){
      int keep=full^(1<<d);
      for(int w:whites[d]){
        U p,q;
        if(closes(adj,w,keep,p,q)){
          good=false;
          learn(p,q);
        }
      }
    }
    return good;
  }
  bool solve(U one,U zero,U& model){
    nodes++;
    U pbest=0,qbest=0;
    for(;;){
      U assigned=one|zero;
      U set1=0,set0=0;
      int best=100;
      pbest=qbest=0;
      for(auto c:cs){
        if((c.pos&zero)||(c.neg&one))continue;
        U p=c.pos&~assigned,q=c.neg&~assigned,u=p|q;
        if(!u)return false;
        int k=pc(u);
        if(k==1){set1|=q;set0|=p;}
        if(k<best){best=k;pbest=p;qbest=q;}
      }
      if(set1&set0)return false;
      if(set1|set0){one|=set1;zero|=set0;continue;}
      if(best==100){model=one;return true;}
      break;
    }
    U b=(pbest|qbest)&-(pbest|qbest);
    if(pbest&b){if(solve(one,zero|b,model))return true;return solve(one|b,zero,model);}
    else{if(solve(one|b,zero,model))return true;return solve(one,zero|b,model);}
  }
  void enumerate(){
    patterns++;
    req=ban=0;cs.clear();
    for(int i=0;i<t;i++){
      req|=U(1)<<ei[x[i]][i];
      for(int j=i+1;j<t;j++)ban|=U(1)<<ei[x[i]][j];
    }
    if(req&ban)exit(2);
    free_mask=((U(1)<<edges.size())-1)&~(req|ban);
    U m;
    auto old=models;
    while(solve(0,0,m)){
      ++models;
      U mask=m|req;
      if(test(mask)){
        ++survivors;cout<<n<<" "<<mask<<"\n";
        learn(m,free_mask^m);
      }
    }
    cerr<<"pattern="<<patterns<<" models="<<models-old<<" clauses="<<cs.size()<<" total_models="<<models<<" nodes="<<nodes<<" survivors="<<survivors<<"\n";
  }
  void gen(int i,int next,int used){
    if(i==t){if(next==n)enumerate();return;}
    if(next<n){x[i]=next;gen(i+1,next+1,used);}
    for(int j=0;j<i;j++)if(!(used>>j&1)){x[i]=j;gen(i+1,next,used|(1<<j));}
  }
  void run(int nn,int tt){
    n=nn;t=tt;full=(1<<n)-1;
    for(int i=0;i<n;i++)for(int j=i+1;j<n;j++){ei[i][j]=ei[j][i]=edges.size();edges.push_back({i,j});}
    whites.resize(n);
    for(int W=0;W<=full;W++)if(__builtin_popcount((unsigned)W)==t)
      for(int d=0;d<n;d++)if(!(W>>d&1))whites[d].push_back(W);
    gen(0,t,0);
    cerr<<"FINAL patterns="<<patterns<<" models="<<models<<" nodes="<<nodes<<" survivors="<<survivors<<" learned="<<learned<<"\n";
  }
};
int main(int argc,char** argv){
  int t=argc>1?atoi(argv[1]):5,n=argc>2?atoi(argv[2]):2*t-1;
  if(t<1||n<t+1||n>2*t||n>11)return 2;
  Census c;c.run(n,t);
}
