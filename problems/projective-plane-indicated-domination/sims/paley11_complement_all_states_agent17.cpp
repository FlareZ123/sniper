#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;

// Independent literal minimax and incremental column-rank census.
// The eleven line columns have squared Euclidean norm seven; all point
// columns have norm one. Every minor is bounded by 7^(11/2)<50,000,
// so rank modulo 1,000,000,007 equals real rank.
constexpr int V=11,N=22,ROWS=12,MOD=1000000007;
constexpr uint32_t TOTAL=uint32_t(1)<<N, PTS=(uint32_t(1)<<V)-1;
array<array<int,ROWS>,N> columns;
array<array<int,ROWS>,ROWS> basis;
array<bool,ROWS> used{};
vector<uint8_t> ranks(TOTAL);
uint64_t rank_insertions=0;
int inv(int a){
  long long ans=1,x=a;int e=MOD-2;
  while(e){if(e&1)ans=ans*x%MOD;x=x*x%MOD;e>>=1;}
  return int(ans);
}
int insert_column(int c){
  auto x=columns[c];
  for(int p=0;p<ROWS;p++)if(x[p]){
    if(used[p]){
      int f=x[p];
      for(int q=p;q<ROWS;q++){
        long long val=x[q]-(long long)f*basis[p][q]%MOD;
        if(val<0)val+=MOD;
        x[q]=int(val);
      }
    }else{
      int scale=inv(x[p]);
      for(int q=p;q<ROWS;q++)basis[p][q]=(long long)x[q]*scale%MOD;
      used[p]=true;rank_insertions++;return p;
    }
  }
  return -1;
}
void enumerate_ranks(int c,uint32_t mask,int rank){
  if(c==N){ranks[mask]=rank;return;}
  enumerate_ranks(c+1,mask,rank);
  int pivot=insert_column(c);
  enumerate_ranks(c+1,mask|(uint32_t(1)<<c),rank+(pivot>=0));
  if(pivot>=0)used[pivot]=false;
}
int main(){
  const bool inD[V]={true,false,true,false,false,false,true,true,true,false,true};
  array<uint32_t,N> closed;
  array<vector<int>,N> choices;
  for(int i=0;i<N;i++)closed[i]=uint32_t(1)<<i;
  for(int p=0;p<V;p++)columns[p][p]=1;
  for(int l=0;l<V;l++){
    columns[V+l][V]=1;
    for(int p=0;p<V;p++)if(inD[(p-l+V)%V]){
      columns[V+l][p]=1;
      closed[p]|=uint32_t(1)<<(V+l);
      closed[V+l]|=uint32_t(1)<<p;
    }
  }
  for(int i=0;i<N;i++)for(int j=0;j<N;j++)if(closed[i]>>j&1)choices[i].push_back(j);
  for(int p=0;p<V;p++){
    if(__builtin_popcount(closed[p])-1!=6)return 2;
    for(int q=0;q<p;q++)if(__builtin_popcount(closed[p]&closed[q])!=3)return 3;
  }
  enumerate_ranks(0,0,0);
  vector<uint8_t> F(TOTAL);
  uint64_t checked=0,dependent=0,independent=0,nonsaving_independent=0;
  for(uint32_t U=0;U<TOTAL;U++){
    int lo=max(__builtin_popcount(U&PTS),__builtin_popcount(U>>V));
    int best=__builtin_popcount(U);
    uint32_t remaining=U;
    while(remaining && best>lo){
      int i=__builtin_ctz(remaining);remaining&=remaining-1;
      int worst=0;
      for(int j:choices[i]){
        worst=max(worst,1+int(F[U&~closed[j]]));checked++;
        if(worst>=best)break;
      }
      best=min(best,worst);
    }
    F[U]=best;
    int r=ranks[U],size=__builtin_popcount(U);
    if(best>r){cerr<<"rank bound failure mask="<<U<<"\n";return 4;}
    if(r<size){
      dependent++;
      if(best>=r){
        cerr<<"DEPENDENT NONSAVING mask="<<U<<" size="<<size<<" rank="<<r<<" value="<<best<<"\n";
        return 5;
      }
    }else{
      independent++;
      bool singleton_complete=true;
      for(int i=0;i<N && singleton_complete;i++)if(U>>i&1){
        bool hit=false;
        for(int j:choices[i])if(__builtin_popcount(U&closed[j])==1){hit=true;break;}
        singleton_complete=hit;
      }
      if((best==r)!=singleton_complete){cerr<<"independent criterion failure mask="<<U<<"\n";return 6;}
      nonsaving_independent+=singleton_complete;
    }
  }
  cout<<"Paley complement(11,6,3) complete exact census: states="<<TOTAL
      <<" dependent="<<dependent<<" dependent_nonsaving=0"
      <<" independent="<<independent<<" independent_nonsaving="<<nonsaving_independent
      <<" full_rank="<<int(ranks.back())<<" full_game="<<int(F.back())
      <<" rank_insertions="<<rank_insertions<<" reply_checks="<<checked<<" PASS\n";
}
