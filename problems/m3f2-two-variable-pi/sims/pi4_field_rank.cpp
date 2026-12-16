#include <bits/stdc++.h>
#include <omp.h>
using namespace std;
struct Field{
 int q,p,mod; vector<vector<uint8_t>> add,mul,sub;vector<uint8_t>inv;
 Field(int q):q(q),p(q),mod(0),add(q,vector<uint8_t>(q)),mul(add),sub(add),inv(q){
  if(q==4)p=2,mod=7; if(q==8)p=2,mod=11; if(q==16)p=2,mod=19; if(q==9)p=3,mod=0;
  for(int a=0;a<q;a++)for(int b=0;b<q;b++){
   if(mod){add[a][b]=a^b;sub[a][b]=a^b;int c=0;for(int i=0;(1<<i)<q;i++)if(b>>i&1)c^=a<<i;for(int i=31-__builtin_clz((unsigned)c|1);(1<<i)>=q;i--)if(c>>i&1)c^=mod<<(i-__builtin_ctz(q));mul[a][b]=c;}
   else if(q==9){add[a][b]=(a%3+b%3)%3+3*((a/3+b/3)%3);sub[a][b]=(a%3+3-b%3)%3+3*((a/3+3-b/3)%3);mul[a][b]=(a%3*(b%3)+6-a/3*(b/3))%3+3*((a%3*(b/3)+a/3*(b%3))%3);}
   else{add[a][b]=(a+b)%q;sub[a][b]=(a+q-b)%q;mul[a][b]=a*b%q;}
  }
  for(int a=1;a<q;a++){for(int b=1;b<q;b++)if(mul[a][b]==1)inv[a]=b;assert(inv[a]);}
 }
};
using M=array<uint8_t,16>;
M mulmat(const M&a,const M&b,const Field&F){M c{};for(int i=0;i<4;i++)for(int k=0;k<4;k++)if(a[4*i+k])for(int j=0;j<4;j++)c[4*i+j]=F.add[c[4*i+j]][F.mul[a[4*i+k]][b[4*k+j]]];return c;}
int main(int argc,char**argv){
 int q=argc>1?atoi(argv[1]):3,d=argc>2?atoi(argv[2]):11,pairs=argc>3?atoi(argv[3]):1200;
 Field F(q);int N=(1<<(d+1))-1,m=q-1;vector<vector<int>>blocks(m*m);vector<int>nx(N+1),ny(N+1);
 for(int w=2;w<=N;w++){nx[w]=nx[w/2]+(w%2==0);ny[w]=ny[w/2]+(w%2==1);}
 for(int w=1;w<=N;w++)blocks[(nx[w]%m)*m+ny[w]%m].push_back(w);
 mt19937 gen(20261130);vector<pair<M,M>>points(pairs);for(auto&[a,b]:points){for(auto&x:a)x=gen()%q;for(auto&x:b)x=gen()%q;}
 vector<M> data((size_t)pairs*(N+1));M I{};for(int i=0;i<4;i++)I[5*i]=1;
 auto start=chrono::steady_clock::now();
 #pragma omp parallel for
 for(int k=0;k<pairs;k++){auto[a,b]=points[k];M*v=data.data()+(size_t)k*(N+1);v[1]=I;for(int i=1;2*i<=N;i++){v[2*i]=mulmat(v[i],a,F);v[2*i+1]=mulmat(v[i],b,F);}}
 cerr<<"generated q="<<q<<" d="<<d<<" pairs="<<pairs<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";
 int total=0,failed=0;
 #pragma omp parallel for schedule(dynamic) reduction(+:total,failed)
 for(int block=0;block<m*m;block++){
  auto&ws=blocks[block];int n=ws.size();if(!n)continue;
  vector<uint8_t> basis((size_t)n*n),row(n);vector<char>seen(n);int rank=0;
  for(int k=0;k<pairs && rank<n;k++)for(int z=0;z<16 && rank<n;z++){
   for(int j=0;j<n;j++)row[j]=data[(size_t)k*(N+1)+ws[j]][z];
   for(int p=0;p<n;p++)if(row[p]){
    uint8_t*B=basis.data()+(size_t)p*n;
    if(!seen[p]){uint8_t c=F.inv[row[p]];for(int j=p;j<n;j++)B[j]=F.mul[c][row[j]];seen[p]=1;rank++;break;}
    const auto&v=F.mul[row[p]];for(int j=p;j<n;j++)row[j]=F.sub[row[j]][v[B[j]]];
   }
  }
  total+=rank;failed+=(rank!=n);
  #pragma omp critical
  cerr<<"block "<<block/m<<","<<block%m<<" rank="<<rank<<"/"<<n<<"\n";
 }
 cerr<<"FINAL "<<q<<" "<<d<<" rank="<<total<<"/"<<N<<" incomplete="<<failed<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";
 assert(total==N && failed==0);
}
