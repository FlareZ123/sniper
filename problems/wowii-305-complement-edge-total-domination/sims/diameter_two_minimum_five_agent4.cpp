// Standalone C++17 exhaustive exclusion at n=13 and n=14 witness check.
#include <bits/stdc++.h>
using namespace std; using U=uint32_t;
int pc(U x){return __builtin_popcount(x);}
int main(){
 vector<pair<int,int>> edges;for(int i=0;i<5;i++)for(int j=i+1;j<5;j++)edges.push_back({i,j});
 int ix[5][5]{};for(int i=0;i<10;i++){auto [a,b]=edges[i];ix[a][b]=ix[b][a]=i;}
 long long total=0,degreePass=0,pairPass=0,noTDS=0;int reps=0;
 vector<array<U,6>> inside;for(int e=0;e<(1<<15);e++){array<U,6> ar{};int k=0;for(int i=0;i<6;i++)for(int j=i+1;j<6;j++,k++)if(e>>k&1){ar[i]|=1u<<(2+j);ar[j]|=1u<<(2+i);}inside.push_back(ar);}
 vector<array<int,4>> sets;for(int a=0;a<13;a++)for(int b=a+1;b<13;b++)for(int c=b+1;c<13;c++)for(int d=c+1;d<13;d++)sets.push_back({a,b,c,d});
 for(int mask=0;mask<1024;mask++){
  array<int,5> perm{0,1,2,3,4};bool canonical=1;
  do{int z=0;for(int i=0;i<10;i++)if(mask>>i&1){auto[a,b]=edges[i];z|=1<<ix[perm[a]][perm[b]];}if(z<mask){canonical=0;break;}}while(next_permutation(perm.begin(),perm.end()));
  if(!canonical)continue;reps++;
  int C[5]={};for(int i=0;i<10;i++)if(mask>>i&1){auto[a,b]=edges[i];C[a]|=1<<b;C[b]|=1<<a;}
  bool ok=1;for(int i=0;i<5;i++){if(pc(C[i])>=4)ok=0;for(int j=0;j<i;j++)if((C[i]|C[j])==31)ok=0;}if(!ok)continue;
  vector<int> valid;for(int m=0;m<32;m++){if(pc(m)>=4)continue;bool good=1;for(int c:C)if((m|c)==31)good=0;if(good)valid.push_back(m);}
  vector<array<int,3>> triples;for(int a:valid)for(int b:valid)if(b>=a&&(a|b)!=31)for(int c:valid)if(c>=b&&(a|c)!=31&&(b|c)!=31&&(a|b|c)==31)triples.push_back({a,b,c});
  long long patterns=0;for(int i=0;i<(int)triples.size();i++)for(int j=i;j<(int)triples.size();j++){
   auto A=triples[i],B=triples[j];bool good=1;
   for(int a:A)for(int b:B)if((a|b)==31)good=0;if(!good)continue;
   for(int x=0;x<5;x++){int deg=pc(C[x]);for(int a:A)deg+=a>>x&1;for(int b:B)deg+=b>>x&1;if(deg<4)good=0;}if(!good)continue;
   for(int x=0;x<5;x++)for(int y=x+1;y<5;y++)if(!(C[x]>>y&1)&&!(C[x]&C[y])){int xy=(1<<x)|(1<<y);bool sees=0;for(int a:A)if((a&xy)==xy)sees=1;for(int b:B)if((b&xy)==xy)sees=1;if(!sees)good=0;}if(!good)continue;patterns++;
   U N0[13]={};auto add=[&](int a,int b){N0[a]|=1u<<b;N0[b]|=1u<<a;};
   add(0,1);for(int x=0;x<3;x++)add(0,2+x);for(int x=0;x<3;x++)add(1,5+x);
   for(int x=0;x<5;x++)for(int y=x+1;y<5;y++)if(C[x]>>y&1)add(8+x,8+y);
   for(int x=0;x<3;x++)for(int y=0;y<5;y++){if(A[x]>>y&1)add(2+x,8+y);if(B[x]>>y&1)add(5+x,8+y);}
   int need[6];for(int x=0;x<6;x++)need[x]=max(0,4-pc(N0[2+x]));
   for(const auto& ar:inside){
    bool z=1;for(int x=0;x<6;x++)if(pc(ar[x])<need[x]){z=0;break;}if(!z)continue;degreePass++;
    U N[13];memcpy(N,N0,sizeof N);for(int x=0;x<6;x++)N[2+x]|=ar[x];
    for(int x=0;x<13&&z;x++)for(int y=x+1;y<13;y++){if(pc(N[x]|N[y])>8||(!(N[x]>>y&1)&&!(N[x]&N[y]))){z=0;break;}}
    if(!z)continue;pairPass++;for(auto s:sets)if((N[s[0]]|N[s[1]]|N[s[2]]|N[s[3]])==8191){z=0;break;}
    if(!z)continue;noTDS++;printf("WITNESS:");for(int x=0;x<13;x++)for(int y=x+1;y<13;y++)if(N[x]>>y&1)printf(" %d-%d",x,y);puts("");
   }
  }total+=patterns;printf("Cmask %d triples %zu patterns %lld\n",mask,triples.size(),patterns);
 }
 printf("reps %d total %lld degreePass %lld pairPass %lld noTDS %lld\n",reps,total,degreePass,pairPass,noTDS);
 const U N[14]={680,1352,8400,419,6244,1049,534,2061,12298,12353,10274,5264,2832,1796};
 int m=14,max4=0;for(int i=0;i<14;i++){assert(!(N[i]>>i&1));for(int j=i+1;j<14;j++){assert((N[i]>>j&1)==(N[j]>>i&1));if(!(N[i]>>j&1))m=min(m,pc(N[i]&N[j]));}}
 for(int a=0;a<14;a++)for(int b=a+1;b<14;b++)for(int c=b+1;c<14;c++)for(int d=c+1;d<14;d++)max4=max(max4,pc(N[a]|N[b]|N[c]|N[d]));
 printf("n14 min nonedge codegree %d max4 %d witness5 union %u\n",m,max4,N[0]|N[1]|N[2]|N[3]|N[4]);
 if(reps!=34||total!=7116||degreePass!=179477986||pairPass!=144||noTDS!=0||m!=1||max4!=13||(N[0]|N[1]|N[2]|N[3]|N[4])!=16383)return 1;
}
