#include <array>
#include <cstdint>
#include <iostream>
#include <vector>
#include <cassert>
#include <algorithm>
#include <sstream>
#include <string>

// Exhaustive signed three-row Radon trades. Exploratory complete classifier:
// theorem correspondence is recorded separately before any promotion.
constexpr int p=17, full=(1<<17)-1;
int mod(int x){x%=p;return x<0?x+p:x;}
int rot(int x,int a){return int(((std::uint64_t(x)<<a)|(std::uint64_t(x)>>(17-a)))&full);}
struct Candidate {int neg,pos;};
int main(){
  std::vector<Candidate> candidates;
  std::array<int,9> perh{};
  for(int neg=1;neg<=full;++neg){
    int h=__builtin_popcount((unsigned)neg);if(h>8)continue;
    bool canonical=true;
    for(int a=1;a<17;++a)if(rot(neg,a)<neg){canonical=false;break;}
    if(!canonical)continue;
    std::vector<int> free;
    for(int k=0;k<17;++k)if(!(neg>>k&1))free.push_back(k);
    unsigned subset=(1u<<h)-1,lim=1u<<free.size();
    while(subset<lim){
      int pos=0;for(int j=0;j<(int)free.size();++j)if(subset>>j&1)pos|=1<<free[j];
      candidates.push_back({neg,pos});++perh[h];
      unsigned a=subset&-subset,b=subset+a;subset=b+(((subset^b)/a)>>2);
    }
  }
  assert(candidates.size()==890290);
  std::cout<<"{\"candidates\":"<<candidates.size()<<",\"byHeavyCount\":[";
  for(int h=1;h<=8;++h){if(h>1)std::cout<<',';std::cout<<perh[h];}
  std::cout<<"],\"cases\":[\n";
  bool first=true;std::uint64_t total=0;std::vector<std::string>witnesses;
  for(int c:{2,3,4})for(int tau=2;tau<17;++tau){
    int inv=1;while(inv*tau%17!=1)++inv;
    int step=mod((c-1)*(inv-1)),a=mod(1+c*(inv-1));
    std::array<int,17> order{},plusA{},plusOne{},plusC{},plusCm1{};
    for(int j=0;j<17;++j){order[j]=j*step%17;plusA[j]=mod(j+a);plusOne[j]=mod(j+1);plusC[j]=mod(j+c);plusCm1[j]=mod(j+c-1);}
    std::array<std::uint64_t,9> survivors{};
    for(auto candidate:candidates){
      int f0[17],f1[17],f2[17];
      for(int k=0;k<17;++k)f0[k]=(candidate.pos>>k&1)-(candidate.neg>>k&1);
      f1[0]=0;int sum=0;
      for(int z=0;z<16;++z){int j=order[z],n=order[z+1];f1[n]=f1[j]-f0[plusA[j]]+f0[plusOne[j]];sum+=f1[n];}
      int j=order[16];assert(f1[j]-f0[plusA[j]]+f0[plusOne[j]]==0);
      if(sum%17)continue;int mean=sum/17;bool okay=true;
      for(int k=0;k<17;++k){f1[k]-=mean;if(candidate.neg>>k&1){if(f1[k]!=-1){okay=false;break;}}else if(f1[k]<0||f1[k]>1){okay=false;break;}}
      if(!okay)continue;
      for(int k=0;k<17;++k){f2[k]=-f0[plusC[k]]-f1[plusCm1[k]];if(candidate.neg>>k&1){if(f2[k]!=-1){okay=false;break;}}else if(f2[k]<0||f2[k]>1){okay=false;break;}}
      if(!okay)continue;
      int sum1=0,sum2=0;
      for(int k=0;k<17;++k){sum1+=f1[k];sum2+=f2[k];
        assert(f0[k]+f1[mod(k-1)]+f2[mod(k-c)]==0);
        assert(f0[k]+f1[mod(k-inv)]+f2[mod(k-c*inv)]==0);}
      assert(sum1==0&&sum2==0);
      assert(c==2&&tau==16);
      ++survivors[__builtin_popcount((unsigned)candidate.neg)];++total;
      int worst=0,bad=0,badTime=-1,badValue=-1,badCount=0;
      for(int t=0;t<17;++t){
        int projection[17]={};
        for(int k=0;k<17;++k){projection[mod(t*k)]+=f0[k];projection[mod(1+t*k)]+=f1[k];projection[mod(c+t*k)]+=f2[k];}
        int mn=*std::min_element(projection,projection+17);worst=std::min(worst,mn);
        if(mn < -1){++bad;badTime=t;badValue=int(std::min_element(projection,projection+17)-projection);badCount=mn;}
      }
      assert(worst < -1 && bad>0 && badTime!=0 && badTime!=1 && badTime!=tau);
      std::ostringstream witness;
      witness<<"{\"negativeMask\":"<<candidate.neg<<",\"positiveFirstMask\":"<<candidate.pos<<",\"minimumProjection\":"<<worst<<",\"badTimes\":"<<bad<<",\"badTime\":"<<badTime<<",\"badValue\":"<<badValue<<",\"badCount\":"<<badCount<<"}";
      witnesses.push_back(witness.str());
    }
    if(!first)std::cout<<",\n";first=false;
    std::cout<<"{\"beta\":[0,1,"<<c<<"],\"tau\":"<<tau<<",\"byHeavyCount\":[";
    for(int h=1;h<=8;++h){if(h>1)std::cout<<',';std::cout<<survivors[h];}
    std::cout<<"]}"<<std::flush;
  }
  assert(total==19&&witnesses.size()==19);
  std::cout<<"\n],\"normalizations\":45,\"candidatesTested\":"<<45*candidates.size()<<",\"tradeSurvivors\":"<<total<<",\"nonnegativeRadonSurvivors\":0,\"negativeWitnesses\":[";
  for(std::size_t i=0;i<witnesses.size();++i){if(i)std::cout<<',';std::cout<<witnesses[i];}
  std::cout<<"],\"verdict\":\"PASS: all nonzero heavy three-row trades violate low-slice nonnegativity\"}\n";
}
