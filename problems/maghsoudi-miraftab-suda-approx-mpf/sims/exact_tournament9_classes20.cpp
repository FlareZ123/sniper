// n=9 complete exact search, B-representatives: 12,346 unlabeled graphs on
// eight vertices extended by all 256 possible neighborhoods of vertex nine.
// Every nine-vertex graph appears up to isomorphism by deleting a vertex.
// Fixed B: solve exact necessary BC+CB=J-I modulo two; enumerate ALL binary
// C solutions by Gaussian elimination; check every integer mixed-wedge count.
#include <bits/stdc++.h>
using namespace std;
using U=uint64_t;
int main(int argc,char**argv){
 if(argc<2){cerr<<"Usage: search n8_unlabelled_masks.txt [start] [end]\n";return 2;}
 vector<U> base;
 {ifstream in(argv[1]);U z;while(in>>z)base.push_back(z);}
 if(base.size()!=12346){cerr<<"Expected 12346 n8 classes, got "<<base.size()<<"\n";return 3;}
 int first=(argc>2?atoi(argv[2]):0),last=(argc>3?atoi(argv[3]):(int)base.size());
 if(first<0||last>(int)base.size()||first>=last)return 2;
 const int n=9;
 vector<pair<int,int>> E8,E9;
 int ix[9][9];memset(ix,-1,sizeof ix);
 for(int i=0;i<8;i++)for(int j=i+1;j<8;j++)E8.emplace_back(i,j);
 for(int i=0;i<n;i++)for(int j=i+1;j<n;j++){ix[i][j]=ix[j][i]=E9.size();E9.emplace_back(i,j);}
 const int N=E9.size();
 U embedding[28];for(int e=0;e<28;e++){auto [i,j]=E8[e];embedding[e]=U(1)<<ix[i][j];}
 U neighbors[8];for(int i=0;i<8;i++)neighbors[i]=U(1)<<ix[i][8];
 U all=(U(1)<<N)-1;
 long long totalB=0,modsol=0,tested=0,valid=0;int maxFree=0;
 for(int ii=first;ii<last;ii++){
  U prefix=0;
  for(int e=0;e<28;e++)if(base[ii]>>e&1)prefix|=embedding[e];
  for(int mask=0;mask<256;mask++){
   U b=prefix;
   for(int i=0;i<8;i++)if(mask>>i&1)b|=neighbors[i];
   totalB++;
   U available=all^b;
   U varmask[36]={0};int vars=0;
   for(int e=0;e<N;e++)if(available>>e&1)varmask[e]=U(1)<<vars++;
   U rows[36]={0};
   for(int e=0;e<N;e++){
    auto [i,j]=E9[e];U row=0;
    for(int k=0;k<n;k++){
     if(k==i||k==j)continue;
     int ik=ix[i][k],jk=ix[j][k];
     if(b>>ik&1)row ^=varmask[jk];
     if(b>>jk&1)row ^=varmask[ik];
    }
    rows[e]=row|(U(1)<<vars);
   }
   int piv[36];fill(piv,piv+36,-1);int rank=0;
   for(int col=0;col<vars;col++){
    int t=rank;while(t<N&&!(rows[t]>>col&1))t++;
    if(t==N)continue;
    swap(rows[rank],rows[t]);piv[rank]=col;
    for(int i=0;i<N;i++)if(i!=rank&&(rows[i]>>col&1))rows[i]^=rows[rank];
    rank++;
   }
   bool consistent=true;
   for(int i=rank;i<N;i++)if(rows[i]>>vars&1)consistent=false;
   if(!consistent)continue;
   modsol++;
   if(std::getenv("DUMP_CONSISTENT_B"))
     cout<<"CANDIDATE_B "<<ii<<" "<<mask<<" "<<b<<"\n";
   int freeN=vars-rank;maxFree=max(maxFree,freeN);
   if(freeN>22){cout<<"UNRESOLVED_FREE_DIM "<<freeN<<" B "<<b<<" rep "<<ii<<" neighborhood "<<mask<<"\n";return 4;}
   U sol=0;
   for(int i=0;i<rank;i++)if(rows[i]>>vars&1)sol |=U(1)<<piv[i];
   U basis[36];int cnt=0;
   for(int j=0;j<vars;j++){
    bool pivot=false;
    for(int i=0;i<rank;i++)if(piv[i]==j)pivot=true;
    if(!pivot){U vec=U(1)<<j;
     for(int i=0;i<rank;i++)if(rows[i]>>j&1)vec|=U(1)<<piv[i];
     basis[cnt++]=vec;
    }
   }
   for(int u=0;u<(1<<freeN);u++){
    U cvars=sol;
    for(int j=0;j<freeN;j++)if(u>>j&1)cvars^=basis[j];
    U c=0;
    for(int e=0;e<N;e++)if(available>>e&1){
     int p=__builtin_popcountll(available&((U(1)<<e)-1));
     if(cvars>>p&1)c|=U(1)<<e;
    }
    bool good=true;
    for(int i=0;i<n&&good;i++)for(int j=i+1;j<n;j++){
     int count=0;
     for(int k=0;k<n;k++)if(k!=i&&k!=j){
      count+=((b>>ix[i][k])&1)*((c>>ix[k][j])&1);
      count+=((b>>ix[j][k])&1)*((c>>ix[k][i])&1);
     }
     if(count!=1){good=false;break;}
    }
    tested++;
    if(good){valid++;cout<<"EXACT n=9 Bmask="<<b<<" Cmask="<<c<<" rep="<<ii<<" neighborhood="<<mask<<" Cfree="<<freeN<<" tested="<<tested<<"\n";return 0;}
   }
  }
  if(ii%500==499)cerr<<"PROGRESS reps="<<ii+1<<" B="<<totalB<<" GF2="<<modsol<<" C="<<tested<<" maxfree="<<maxFree<<"\n";
 }
 cout<<"EXHAUSTED n=9 rep-range="<<first<<".."<<last<<" B="<<totalB<<" GF2-consistent-B="<<modsol<<" max-free="<<maxFree<<" tested-C="<<tested<<" exact="<<valid<<"\n";
 return 0;
}
