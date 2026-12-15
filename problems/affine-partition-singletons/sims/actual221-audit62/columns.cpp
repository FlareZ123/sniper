// Independent exhaustive signed full-column classification, F17.
#include <bits/stdc++.h>
using namespace std;
using U=__uint128_t;
int pc(U x){return __builtin_popcountll((uint64_t)x)+__builtin_popcountll((uint64_t)(x>>64));}
int mod(int x){x%=17;return x<0?x+17:x;}
vector<vector<int>> reps(int k){
 vector<vector<int>> out;
 for(unsigned m=0;m<(1u<<17);m++)if(__builtin_popcount(m)==k){
  vector<int>s;for(int a=0;a<17;a++)if(m>>a&1)s.push_back(a);
  bool ok=true;for(int u=1;u<17&&ok;u++)for(int v=0;v<17;v++){unsigned n=0;for(int a:s)n|=1u<<mod(u*a+v);if(n<m){ok=false;break;}}
  if(ok)out.push_back(s);
 }return out;
}
struct Dir{U forced=0;vector<U> clauses;};
struct Search{
 int budget,N;array<U,4> rows;uint64_t nodes=0;
 bool dfs(U M,const vector<U>& C){
  nodes++;int left=budget-pc(M);if(left<0)return false;
  int rowneed=0;for(U r:rows)rowneed+=max(0,N-pc(M&r));if(rowneed>left)return false;
  U disj=0;int pack=0,uncovered=0;U choice=0;
  array<int,68>score{};
  for(U c:C)if(!(c&M)){
   uncovered++;
   if(!(c&disj)){disj|=c;pack++;if(pack>left)return false;}
   for(int i=0;i<68;i++)if(c>>i&1)score[i]++;
   choice=c;
  }
  if(!uncovered)return true;
  if(left==0)return false;
  sort(score.begin(),score.end(),greater<>());
  int cap=0;for(int i=0;i<left&&i<68;i++)cap+=score[i];if(cap<uncovered)return false;
  vector<pair<int,int>> branch;
  for(int i=0;i<68;i++)if(choice>>i&1){
    int s=0;for(U c:C)if(!(c&M)&&(c>>i&1))s++;branch.push_back({s,i});
  }
  sort(branch.begin(),branch.end(),greater<>());
  for(auto [s,i]:branch)if(dfs(M|(U(1)<<i),C))return true;
  return false;
 }
};
int main(){
 auto A=reps(4);assert(A.size()==11);
 uint64_t cases=0,found=0,nodes=0;
 map<tuple<int,int,int>,uint64_t> good;
 for(int N=2;N<=8;N++){
  auto K=reps(N);
  uint64_t ncases=0,nfound=0;
  for(auto a:A)for(auto k:K){
   U neg=0;array<U,4>rows{};
   for(int i=0;i<4;i++){rows[i]=((U(1)<<17)-1)<<(17*i);for(int x:k)neg|=U(1)<<(17*i+x);}
   vector<Dir> dirs;
   for(int u=1;u<17;u++){
    Dir d;bool ok=true;
    for(int z=0;z<17;z++){
     U fiber=0;for(int i=0;i<4;i++)fiber|=U(1)<<(17*i+mod(z-u*a[i]));
     int n=pc(fiber&neg);if(n>=3){ok=false;break;}
     U avail=fiber&~neg;
     if(n==2)d.forced|=avail;else if(n==1)d.clauses.push_back(avail);
    }
    if(ok)dirs.push_back(move(d));
   }
   for(int e=4;e<=13;e++)if(e+8*N<=68){
    int budget=e+4*N;
    // h=e+3 is mandatory. For potentially surviving profiles also check
    // e+4 and e+5; feasibility at any larger h implies at these h.
    int hmax=(N==4&&e==4)?e+5:(N==4&&e==5)?e+4:e+3;
    for(int H=e+3;H<=hmax;H++)if(H<=int(dirs.size())){
     auto enumDirs=[&](auto&&self,int start,int remaining,U M,vector<int>&sel)->void{
      if(!remaining){
       if(H==e+3)ncases++;
       if(pc(M)>budget)return;
       int rowneed=0;for(U row:rows)rowneed+=max(0,N-pc(row&M));if(pc(M)+rowneed>budget)return;
       vector<U>C;for(int j:sel)for(U x:dirs[j].clauses)if(!(x&M))C.push_back(x);
       sort(C.begin(),C.end());C.erase(unique(C.begin(),C.end()),C.end());
       Search s{budget,N,rows};bool yes=s.dfs(M,C);nodes+=s.nodes;
       if(yes){good[{N,e,H}]++;if(H==e+3)nfound++;}
       return;
      }
      for(int j=start;j+remaining<=int(dirs.size());j++){
       sel.push_back(j);self(self,j+1,remaining-1,M|dirs[j].forced,sel);sel.pop_back();
      }
     };
     vector<int>sel;enumDirs(enumDirs,0,H,0,sel);
    }
   }
  }
  cout<<"N "<<N<<" CASES "<<ncases<<" FEASIBLE "<<nfound<<"\n";cases+=ncases;found+=nfound;
 }
 for(auto [k,v]:good){auto [n,e,h]=k;cout<<"FEASIBLE N,e,h "<<n<<" "<<e<<" "<<h<<" : "<<v<<"\n";}
 map<tuple<int,int,int>,uint64_t>expected={{{4,4,7},8},{{4,4,8},1},{{4,5,8},1}};
 assert(good==expected);
 assert(cases==1576766&&found==9);
 cout<<"TOTAL "<<cases<<" FEASIBLE "<<found<<" NODES "<<nodes<<"\n";
}
