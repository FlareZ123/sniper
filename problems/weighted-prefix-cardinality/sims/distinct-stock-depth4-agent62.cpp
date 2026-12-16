#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <cstdlib>
using namespace std;
using U=unsigned;
int pc(U x){return __builtin_popcount(x);}
int id[4][4];
array<array<int,4>,24> P;
U maxLong(U S,U D,U R,U Q){
 U L=S|R,B=D|Q;
 for(int a=0;a<4;a++)for(int b=0;b<4;b++)if(a!=b){U p=1u<<id[a][b];
  if(((D&p)&&(L>>a&1u))||((Q&p)&&(S>>a&1u)))if(!(R>>b&1u))return 0xFFFF;
 }
 U result=0;
 for(int i=0;i<24;i+=4){
  U T=0,F=0,E=0,G=0,H=0;
  for(int j=0;j<4;j++){
   auto [a,b,c,d]=P[i+j];U ab=1u<<id[a][b],bc=1u<<id[b][c],cd=1u<<id[c][d];
   bool ap=L>>a&1u, bp=S>>b&1u, dr=R>>d&1u;
   if((!ap||(Q&bc))&&(!(B&ab)||(R>>c&1u)))T|=1u<<j;
   if((!(B&ab)||(Q&cd))&&(!ap||((!bp||(Q&cd))&&(!(D&bc)||dr))))F|=1u<<j;
   if(!dr)E|=1u<<j;
   if(ap)G|=1u<<j;
   if(S>>a&1u)H|=1u<<j;
  }
  auto rot=[](U x){return ((x<<1)|(x>>3))&15u;};
  int best=0;
  for(U f=F;;f=(f-1)&F){
   if(!(rot(f&H)&f))best=max(best,pc(f)+pc(T&~(f&E)&~rot(f&G)));
   if(!f)break;
  }
  result+=best;
 }
 return result;
}
// Independent complete depth-three state enumeration (all ordered pairs and triples).
void depth3(){
 int ix[3][3],k=0;for(int a=0;a<3;a++)for(int b=0;b<3;b++)if(a!=b)ix[a][b]=k++;
 uint64_t valid=0;int maxex=-1000;
 for(int s=0;s<=3;s++){
  U S=(1u<<s)-1,free=7u^S;
  for(U D=0;D<64;D++)for(U R=free;;R=(R-1)&free){
   U dfree=63u^D;
   for(U Q=dfree;;Q=(Q-1)&dfree){
    bool ok=true;U L=S|R,B=D|Q;
    for(int a=0;a<3;a++)for(int b=0;b<3;b++)if(a!=b){U p=1u<<ix[a][b];
     if(((D&p)&&(L>>a&1u))||((Q&p)&&(S>>a&1u)))if(!(R>>b&1u))ok=false;
    }
    if(ok){int t=0;array<int,3> w={0,1,2};do{auto [a,b,c]=w;
     if((!(L>>a&1u)||(Q>>ix[b][c]&1u))&&(!(B>>ix[a][b]&1u)||(R>>c&1u)))t++;
    }while(next_permutation(w.begin(),w.end()));
     valid++;int ex=2*s+pc(D)+t-6;maxex=max(maxex,ex);if(ex>0){cerr<<"depth3 counterexample\n";exit(1);}
    }
    if(!Q)break;
   }
   if(!R)break;
  }
 }
 cout<<"depth3 valid="<<valid<<" max excess="<<maxex<<endl;
}
int main(int argc,char**argv){
 depth3();
 int k=0;for(int a=0;a<4;a++)for(int b=0;b<4;b++)if(a!=b)id[a][b]=k++;
 array<int,3> q={1,2,3};k=0;do {array<int,4> p={0,q[0],q[1],q[2]};for(int j=0;j<4;j++){P[k++]=p;rotate(p.begin(),p.begin()+1,p.end());}}while(next_permutation(q.begin(),q.end()));
 int only=argc>1?atoi(argv[1]):-1;
 uint64_t count=0,invalid=0;int maxex=-1000;
 for(int s=0;s<=4;s++){
  if(only>=0&&s!=only)continue;
  U S=(1u<<s)-1, sfree=15u^S;uint64_t cases=0,ok=0;int maxs=-1000;
  for(U D=0;D<4096;D++){
   U dfree=4095^D;
   for(U R=sfree;;R=(R-1)&sfree){
    // Skip impossible short prefix constraints before enumerating Q.
    bool fail=false;
    for(int a=0;a<4;a++)for(int b=0;b<4;b++)if(a!=b&&((D>>id[a][b])&1u)&&(((S|R)>>a)&1u)&&!((R>>b)&1u))fail=true;
    if(!fail)for(U Q=dfree;;Q=(Q-1)&dfree){
     cases++;U n=maxLong(S,D,R,Q);
     if(n!=0xFFFF){ok++;int ex=6*s+2*pc(D)+int(n)-24;maxs=max(maxs,ex);if(ex>0){cout<<"COUNTEREXAMPLE state "<<s<<" "<<D<<" "<<R<<" "<<Q<<" "<<n<<" ex "<<ex<<endl;return 1;}}
     if(!Q)break;
    }
    if(!R)break;
   }
  }
  cout<<"s="<<s<<" states="<<cases<<" valid="<<ok<<" max excess="<<maxs<<endl;
  count+=cases;invalid+=cases-ok;maxex=max(maxex,maxs);
 }
 cout<<"total="<<count<<" invalid="<<invalid<<" max excess="<<maxex<<endl;
}
