// Exhaustive existential exact BC tournament with first-factor B reduced to
// a complete list of (n-1)-vertex unlabelled graph representatives, extended
// by all 2^(n-1) new-vertex neighborhoods. n=9 or 10 supported.
// GF(2) elimination for a necessary equation; every binary C solution then
// undergoes exact integer mixed-wedge test. Early inconsistency detection.
#include <bits/stdc++.h>
using namespace std;
using U=uint64_t;
int main(int argc,char**argv){
 if(argc<3){cerr<<"Usage: search (8|9) base_masks.txt [first] [last]\n";return 2;}
 int baseN=atoi(argv[1]),n=baseN+1;
 if(baseN<8||baseN>9)return 2;
 vector<U> base;
 {ifstream in(argv[2]);U v;while(in>>v)base.push_back(v);}
 size_t expected=(baseN==8?12346:274668);
 if(base.size()!=expected){cerr<<"Expected "<<expected<<" classes but got "<<base.size()<<"\n";return 3;}
 int first=(argc>3?atoi(argv[3]):0),last=(argc>4?atoi(argv[4]):(int)base.size());
 if(first<0||last>(int)base.size()||first>=last)return 2;
 int ix[10][10];memset(ix,-1,sizeof ix);
 vector<pair<int,int>> E;
 for(int i=0;i<n;i++)for(int j=i+1;j<n;j++){ix[i][j]=ix[j][i]=E.size();E.emplace_back(i,j);}
 int N=E.size();
 vector<pair<int,int>> baseE;
 for(int i=0;i<baseN;i++)for(int j=i+1;j<baseN;j++)baseE.emplace_back(i,j);
 U embed[36],neighbor[9];
 for(int e=0;e<(int)baseE.size();e++){auto [i,j]=baseE[e];embed[e]=U(1)<<ix[i][j];}
 for(int i=0;i<baseN;i++)neighbor[i]=U(1)<<ix[i][baseN];
 U all=(U(1)<<N)-1;
 long long totalB=0,modsol=0,checkedC=0,exact=0;int maxFree=0;
 auto start=chrono::steady_clock::now();
 for(int rep=first;rep<last;rep++){
  U prefix=0;
  for(int e=0;e<(int)baseE.size();e++)if(base[rep]>>e&1)prefix|=embed[e];
  for(int extension=0;extension<(1<<baseN);extension++){
   U b=prefix;
   for(int i=0;i<baseN;i++)if(extension>>i&1)b|=neighbor[i];
   totalB++;
   U available=all^b;
   U varmask[45]={0};int vars=0;
   for(int e=0;e<N;e++)if(available>>e&1)varmask[e]=U(1)<<vars++;
   U onlyVar=(U(1)<<vars)-1;
   U basis[45]={0};int rank=0;
   bool consistent=true;
   for(int e=0;e<N&&consistent;e++){
    auto [i,j]=E[e];U row=U(1)<<vars;
    for(int k=0;k<n;k++){
     if(k==i||k==j)continue;
     int ik=ix[i][k],jk=ix[j][k];
     if(b>>ik&1)row ^=varmask[jk];
     if(b>>jk&1)row ^=varmask[ik];
    }
    while(true){
     U lower=row&onlyVar;
     if(lower==0){if(row!=0)consistent=false;break;}
     int p=63-__builtin_clzll(lower);
     if(basis[p]==0){basis[p]=row;rank++;break;}
     row ^=basis[p];
    }
   }
   if(!consistent)continue;
   modsol++;
   if(std::getenv("DUMP_CONSISTENT_B"))cout<<"CANDIDATE_B "<<rep<<" "<<extension<<" "<<b<<"\n";
   int freeN=vars-rank;maxFree=max(maxFree,freeN);
   if(freeN>22){cout<<"UNRESOLVED_FREE_DIM "<<freeN<<" B "<<b<<" rep "<<rep<<" extension "<<extension<<"\n";return 4;}
   U particular=0;
   for(int p=0;p<vars;p++)if(basis[p]){
    int v=((basis[p]>>vars)&1) ^ (__builtin_popcountll((basis[p]&onlyVar)&particular)&1);
    if(v)particular|=U(1)<<p;
   }
   U gens[45];int count=0;
   for(int free=0;free<vars;free++)if(!basis[free]){
    U vec=U(1)<<free;
    for(int p=0;p<vars;p++)if(basis[p]){
     if(__builtin_popcountll((basis[p]&onlyVar)&vec)&1)vec|=U(1)<<p;
    }
    gens[count++]=vec;
   }
   if(count!=freeN){cerr<<"Bad basis size\n";return 5;}
   for(int assignment=0;assignment<(1<<freeN);assignment++){
    U cv=particular;
    for(int j=0;j<freeN;j++)if(assignment>>j&1)cv^=gens[j];
    U c=0;int var=0;
    for(int e=0;e<N;e++)if(available>>e&1){if(cv>>var&1)c|=U(1)<<e;var++;}
    bool good=true;
    for(int i=0;i<n&&good;i++)for(int j=i+1;j<n;j++){
     int mixed=0;
     for(int k=0;k<n;k++)if(k!=i&&k!=j){
      mixed+=((b>>ix[i][k])&1)*((c>>ix[k][j])&1);
      mixed+=((b>>ix[j][k])&1)*((c>>ix[k][i])&1);
     }
     if(mixed!=1){good=false;break;}
    }
    checkedC++;
    if(good){exact++;cout<<"EXACT n="<<n<<" B="<<b<<" C="<<c<<" rep="<<rep<<" extension="<<extension<<"\n";return 0;}
   }
  }
  if((rep-first+1)%5000==0){double sec=chrono::duration<double>(chrono::steady_clock::now()-start).count();
   cerr<<"PROGRESS n="<<n<<" reps="<<(rep-first+1)<<" B="<<totalB<<" GF2="<<modsol<<" C="<<checkedC<<" maxfree="<<maxFree<<" sec="<<sec<<"\n";}
 }
 double sec=chrono::duration<double>(chrono::steady_clock::now()-start).count();
 cout<<"EXHAUSTED n="<<n<<" rep-range="<<first<<".."<<last<<" B="<<totalB<<" GF2="<<modsol<<" integer-C="<<checkedC<<" max-free="<<maxFree<<" exact="<<exact<<" sec="<<sec<<"\n";
 return 0;
}
