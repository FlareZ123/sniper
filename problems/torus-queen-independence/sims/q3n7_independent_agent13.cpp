// Independent Agent 13 implementation of the Q_3(7) exact search.
// Uses std::bitset and a separately written graph/orbit/search implementation.
#include <algorithm>
#include <array>
#include <bitset>
#include <iostream>
#include <map>
#include <set>
#include <vector>
using namespace std;
constexpr int q=7, N=q*q*q;
using Vec=array<int,3>;
using Mask=bitset<N>;
array<Vec,N> vertices;
array<Mask,N> safe;
set<int> queenMoves;
int modq(int x){x%=q;return x<0?x+q:x;}
int encode(const Vec&x){return x[0]*q*q+x[1]*q+x[2];}

void makeGraph(){
  set<Vec> directions;
  for(int a=-1;a<=1;a++)for(int b=-1;b<=1;b++)for(int c=-1;c<=1;c++){
    if(!(a||b||c))continue;
    Vec e{a,b,c};
    int first=a?a:(b?b:c);
    if(first<0)for(int &z:e)z=-z;
    directions.insert(e);
  }
  if(directions.size()!=13)throw 1;
  for(const Vec&e:directions)for(int t=1;t<q;t++)
    queenMoves.insert(encode({modq(t*e[0]),modq(t*e[1]),modq(t*e[2])}));
  if(queenMoves.size()!=78)throw 2;
  int v=0;
  for(int a=0;a<q;a++)for(int b=0;b<q;b++)for(int c=0;c<q;c++)vertices[v++]={a,b,c};
  for(int i=0;i<N;i++)for(int j=i+1;j<N;j++){
    Vec d{modq(vertices[j][0]-vertices[i][0]),
          modq(vertices[j][1]-vertices[i][1]),
          modq(vertices[j][2]-vertices[i][2])};
    if(!queenMoves.count(encode(d))){safe[i].set(j);safe[j].set(i);}
  }
  for(const auto&m:safe)if(m.count()!=264)throw 3;
}

Vec orbitRepresentative(const Vec&v){
  array<int,3> permutation{0,1,2};
  Vec least{q,q,q};
  do{
    for(int signs=0;signs<8;signs++)for(int scalar=1;scalar<q;scalar++){
      Vec w{};
      for(int i=0;i<3;i++)
        w[i]=modq(scalar*((signs&(1<<i))?-1:1)*v[permutation[i]]);
      if(w<least)least=w;
    }
  }while(next_permutation(permutation.begin(),permutation.end()));
  return least;
}

// Each color class is an independent set in the candidate graph, so a clique
// extension uses at most one vertex of each color. _Find_first is a
// libstdc++ bitset bit-scan (compile with g++/libstdc++).
vector<int> colorOrder(const Mask&candidates,vector<int>&upper){
  Mask uncolored=candidates;
  vector<int> order;
  int color=0;
  while(uncolored.any()){
    ++color;
    Mask available=uncolored;
    while(available.any()){
      int v=(int)available._Find_first();
      order.push_back(v);
      upper.push_back(color);
      uncolored.reset(v);
      available.reset(v);
      available &= ~safe[v];
    }
  }
  return order;
}

long long nodes=0,branches=0,prunes=0;
int bestSize=2;
vector<int> current,bestWitness;
void extendClique(Mask candidates){
  ++nodes;
  vector<int> upper;
  vector<int> order=colorOrder(candidates,upper);
  for(int i=(int)order.size()-1;i>=0;i--){
    if((int)current.size()+upper[i]<=bestSize){++prunes;return;}
    int v=order[i];
    if(!candidates[v])continue;
    ++branches;
    current.push_back(v);
    Mask next=candidates&safe[v];
    if(next.any())extendClique(next);
    else if((int)current.size()>bestSize){bestSize=(int)current.size();bestWitness=current;}
    current.pop_back();
    candidates.reset(v);
  }
}

int main(){
  makeGraph();
  map<Vec,int> orbitSizes;
  for(int i=1;i<N;i++)++orbitSizes[orbitRepresentative(vertices[i])];
  int orbitTotal=0;
  vector<Vec> safeRoots;
  cout<<"stabilizer_orbits:";
  for(const auto&[r,count]:orbitSizes){
    orbitTotal+=count;
    cout<<" ("<<r[0]<<","<<r[1]<<","<<r[2]<<"):"<<count;
    if(!queenMoves.count(encode(r)))safeRoots.push_back(r);
  }
  if(orbitSizes.size()!=7||orbitTotal!=N-1||safeRoots.size()!=4)throw 4;
  cout<<"\nvertices=343, queen_degree=78, safe_degree=264, stabilizer_orbits="
      <<orbitSizes.size()<<", safe_root_orbits="<<safeRoots.size()<<"\n";
  const int origin=0;
  for(const Vec&r:safeRoots){
    int root=encode(r);
    Mask candidates=safe[origin]&safe[root];
    cout<<"root ("<<r[0]<<","<<r[1]<<","<<r[2]<<") candidates="<<candidates.count()<<"\n";
    current={origin,root};
    extendClique(candidates);
  }
  int checkedPairs=0;
  for(int i=0;i<(int)bestWitness.size();i++)for(int j=i+1;j<(int)bestWitness.size();j++){
    Vec d{modq(vertices[bestWitness[j]][0]-vertices[bestWitness[i]][0]),
          modq(vertices[bestWitness[j]][1]-vertices[bestWitness[i]][1]),
          modq(vertices[bestWitness[j]][2]-vertices[bestWitness[i]][2])};
    if(queenMoves.count(encode(d)))throw 5;
    ++checkedPairs;
  }
  if(bestSize!=19||checkedPairs!=171)throw 6;
  cout<<"Q_3(7)="<<bestSize<<", nodes="<<nodes<<", branches="<<branches
      <<", color_prunes="<<prunes<<"\nwitness:";
  for(int i:bestWitness)cout<<" ("<<vertices[i][0]<<","<<vertices[i][1]<<","<<vertices[i][2]<<")";
  cout<<"\nverified_witness_pairs="<<checkedPairs<<"\n";
}
