#include <array>
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <map>
#include <vector>
using namespace std;
int main(){
 vector<int>C;for(int m=0;m<4096;m++){int x=0;for(int j=0;j<12;j++)if(m>>j&1)x^=j+4;if(!x)C.push_back(m);}
 array<long long,12> n{},patterns{},candidates{};map<array<int,4>,long long> types;
 vector<int> dual;for(int w=1;w<16;w++){int d=0;for(int j=0;j<12;j++)if(__builtin_popcount((unsigned)(w&(j+4)))%2)d|=1<<j;dual.push_back(d);}
 // Type 4 (bit zero) is absent: f(q)=0. For each support, project
 // the binary kernel and classify all signs by its translation cosets.
 for(int S=2;S<4096;S+=2){
  vector<int>js,proj;for(int j=1;j<12;j++)if(S>>j&1)js.push_back(j);int k=js.size();
  vector<bool> seen(4096);for(int c:C)if(!seen[c&S])seen[c&S]=true,proj.push_back(c&S);
  sort(proj.begin(),proj.end());fill(seen.begin(),seen.end(),false);vector<int> reps;
  for(int m=0;m<4096;m++)if((m&S)==m&&!seen[m]){reps.push_back(m);for(int c:proj)seen[c^m]=true;}
  if(proj.size()*reps.size()!=(1u<<k))return 2;
  vector<int>masks;for(int m=S;;m=(m-1)&S){masks.push_back(m);if(!m)break;}
  sort(masks.begin(),masks.end());
  for(int B:masks){ // magnitude 2 on B, magnitude 1 on S minus B
   int bcnt=__builtin_popcount((unsigned)B),sum=k+bcnt;bool any=false;
   for(int r:reps){candidates[k]++;bool good=true;
    for(int c:proj){int neg=c^r;int s=sum-2*(__builtin_popcount((unsigned)neg)+__builtin_popcount((unsigned)(neg&B)));if(s%5==0){good=false;break;}}
    bool predicted=false;
    if(k==1)predicted=true;
    if(k==2)predicted=bcnt==1;
    if(k==3)predicted=bcnt==0||bcnt==3;
    if(k==6&&find(dual.begin(),dual.end(),S)!=dual.end()){
     int parity=__builtin_popcount((unsigned)r)%2;
     predicted=(bcnt==0||bcnt==1||bcnt==6)?parity==0:bcnt==5&&parity==1;
    }
    if(k==7)for(int w:dual)if((w&S)==w&&__builtin_popcount((unsigned)w)==6){
     bool magnitudes=(B==(S^w)||B==w);
     if(magnitudes&&__builtin_popcount((unsigned)(r&w))%2==1)predicted=true;
    }
    if(k==8&&find(dual.begin(),dual.end(),S)!=dual.end())predicted=(bcnt==0||bcnt==8)&&__builtin_popcount((unsigned)r)%2==1;
    if(good!=predicted){cerr<<"classification mismatch "<<S<<" "<<B<<" "<<r<<"\n";return 3;}
    if(good){n[k]++;any=true;types[{k,bcnt,(int)proj.size(),(int)reps.size()}]++;}
   }if(any)patterns[k]++;
  }
 }
 cout<<"kernel "<<C.size()<<"\n";
 for(int k=1;k<=11;k++)cout<<k<<" magnitude/support "<<patterns[k]<<" sign-coset witnesses "<<n[k]<<" candidates "<<candidates[k]<<"\n";
 for(auto [t,v]:types)cout<<"type "<<t[0]<<" "<<t[1]<<" "<<t[2]<<" "<<t[3]<<": "<<v<<"\n";
 cout<<"PASS: every sign-coset candidate agrees with classification\n";
}
