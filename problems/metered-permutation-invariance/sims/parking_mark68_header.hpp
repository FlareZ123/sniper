// Exact classical prefix weights for singleton low sites plus one anonymous tail.
#include <unordered_map>
using U128=__uint128_t;
struct MassPair{U mass=0,run=0;};
struct Mark4{U w0=0,w1=0,r1=0,b0=0;};
int lowL,tailG;vector<unordered_map<U,Mark4>> sigtable;
string dec128(U128 x){string s;do{s.push_back('0'+x%10);x/=10;}while(x);reverse(s.begin(),s.end());return s;}
U checked(U128 x){assert(x<=UINT64_MAX);return U(x);}
using MarkMass=unordered_map<U,Mark4>;
MarkMass marktotals(int h,int degree){
 // Exact occupancy-only high-prefix recurrence; all marked stages <= h.
 using Rows=unordered_map<U,vector<U>>;Rows cur;int masks=1<<tailG;cur[0].assign(masks,0);cur[0][0]=1;
 for(int p=0;p<h;p++){
  Rows nxt;
  for(const auto& [key,v]:cur){int used=0;for(int j=0;j<p;j++)used+=(key>>(4*j))&15;
   for(int k=0;k<=degree-used;k++){
    U kk=key|(U(k)<<(4*p));auto& z=nxt[kk];assert(z.empty());z.assign(masks,0);
    for(int m=0;m<masks;m++)if(v[m]){
     unsigned holes=(masks-1)^m;
     while(holes){int y=__builtin_ctz(holes);holes&=holes-1;int next=m|(1<<y);int gap=(holes?__builtin_ctz(holes):tailG)-y;
      unsigned free=(masks-1)^next;int r=free?__builtin_ctz(free):tailG;
      U w=gap;for(int j=0;j<k;j++)w=checked(U128(w)*r);
      z[next]=checked(U128(z[next])+U128(w)*v[m]);
     }
    }
   }
  }
  cur.swap(nxt);
 }
 MarkMass out;for(const auto&[key,v]:cur){U128 a=0,b=0,c=0,d=0;for(int m=0;m<masks;m++)if(v[m]){unsigned free=(masks-1)^m;if(m&1){b+=v[m];c+=U128(v[m])*(free?__builtin_ctz(free):tailG);}else{a+=v[m];free&=~1u;d+=U128(v[m])*(free?__builtin_ctz(free):tailG);}}out.emplace(key,Mark4{checked(a),checked(b),checked(c),checked(d)});}return out;
}
void preparePrefix(){
 lowL=B-1;tailG=g[B-1];assert(lowL<=15&&tailG<=15&&t<=12);for(int j=0;j<lowL;j++)assert(g[j]==1);
 sigtable.resize(t);int p=t-1;size_t entries=0;
 for(int h=max(0,p-lowL);h<=min(p,tailG);h++){
  auto& table=sigtable[h];if(!h){table[0]={1,0,0,1};entries++;continue;}
  int b=p-h;auto m=marktotals(h,b);int ds[TMAX],js[TMAX];
  auto make=[&](auto&& make,int k,int d0,int j0,U sig)->void{
   U128 A=0,B=0,C=0,D=0;
   auto eval=[&](auto&& eval,int i,U key,U coeff)->void{
    if(i==k){auto z=m.at(key);A+=U128(coeff)*z.w0;B+=U128(coeff)*z.w1;C+=U128(coeff)*z.r1;D+=U128(coeff)*z.b0;return;}
    eval(eval,i+1,key,coeff*ds[i]);eval(eval,i+1,key+(U(1)<<(4*(js[i]-1))),coeff);
   };eval(eval,0,0,1);
   assert(C<=U128(tailG)*B&&D<=U128(tailG)*A);assert(table.emplace(sig,Mark4{checked(A),checked(B),checked(C),checked(D)}).second);
   if(k==b)return;
   for(int d=d0;d<=lowL;d++)for(int j=j0;j<=h;j++){ds[k]=d;js[k]=j;make(make,k+1,d+1,j,sig|(U(j)<<(4*(d-1))));}
  };make(make,0,1,1,0);entries+=table.size();
 }
 cerr<<"EXACT_PREFIX_TABLE signatures="<<entries<<"\n";
}
// Evaluate the classical mass of a projected survivor word and the weighted
// leading-run sum. The chronological word is the physical word rotated by r.
Mark4 prefixMass(const array<uint8_t,TMAX>& word,int r,unsigned& holes){
 int p=t-1,h=0;U sig=0,P=1;holes=(1u<<lowL)-1;
 for(int j=0;j<p;j++){
  int i=r+j;if(i>=p)i-=p;int y=word[i];
  if(y==lowL){h++;continue;}
  assert(y<lowL&&(holes&(1u<<y)));holes^=1u<<y;
  unsigned high=holes&(~0u<<y);int d=(high?__builtin_ctz(high):lowL)-y;
  if(!high&&h){assert(((sig>>(4*(d-1)))&15)==0);sig|=U(h)<<(4*(d-1));}
  else P*=d;
 }
 const Mark4& z=sigtable[h].at(sig);
 return {checked(U128(P)*z.w0),checked(U128(P)*z.w1),checked(U128(P)*z.r1),checked(U128(P)*z.b0)};
}
