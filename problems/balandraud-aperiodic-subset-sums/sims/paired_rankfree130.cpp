#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <set>
#include <vector>
using I=std::int64_t;
I F(I n) { assert(n>=0); return 1+(n+1)*(n+1)/4; }
I Q(I c,I L) {
  assert(c>=0 && L>=1);
  I t=c/L,s=c%L;
  return 1+(L-s)*(F(t)-1)+s*(F(t+1)-1);
}
I isqrt(I x){assert(x>=0);I l=0,r=x+1;while(r-l>1){I mid=l+(r-l)/2;if(mid<=x/mid)l=mid;else r=mid;}return l;}
I ceildiv(I x,I y){assert(y>0);return x>=0?(x+y-1)/y:x/y;}
// All ranks at once: only |P[2]|>=2, not the actual rank, is used.
void medium(){
 I profiles=0;std::array<I,2> rows{},survivors{};
 for(I m=14;m<512;++m){
   I f=F(m),lo=std::max(I(100),F(m-1)+1),hi=f-1+(2*m-3)/4;
   for(I M=(lo+3)/4*4;M<=hi;M+=4){
     I D=std::max(I(1),M-f+1),v2=2*m-3-4*D;
     if(v2<0)continue;
     I v=isqrt(v2);if((v-m)%2!=0)--v;if(v<0)continue;
     if(m>M-2||M>=2*f)continue;
     ++profiles;
     // enumerate all proper divisors h divisible by four; independent of rank
     std::vector<I> hs;
     for(I q=2;q*q<=M;++q)if(M%q==0){if(M/q%4==0)hs.push_back(M/q);if(q%4==0&&q!=M/q)hs.push_back(q);}
     for(I h:hs){I q=M/h;
       for(int phase=0;phase<=1;++phase){
         I b=phase==0?4:(m+v)/4+2;
         I L=phase==0?3*h/4:h/2;
         I cap=phase==0?3:2;
         for(I a=std::max(I(0),m-b-q+2);a<=std::min(m,L-cap);++a){
           if(F(a)>=h||q*F(a)>=f)continue;
           ++rows[phase];
           I x=m-a,c=std::max(I(0),x-b);
           if(phase==1)c=std::max({c,I(1),ceildiv(3*x-v,4)-2,ceildiv(2*x,3)-2});
           I z=std::max(c+1,Q(c,L));
           if(phase==1){I c1=std::max(ceildiv(c,2),ceildiv(x,2)-1),c2=std::max(I(0),c-c1);z=std::max(z,Q(c1,h/4)+Q(c2,h/4)-1);}
           if(z>=q)continue;
           I B=std::max(F(a),h/2);
           if((q-z)*(h-B)<D||h*z+(q-z)*B>=f)continue;
           ++survivors[phase];std::cerr<<"SURVIVOR "<<phase<<' '<<m<<' '<<M<<' '<<v<<' '<<h<<' '<<a<<' '<<z<<'\n';
         }
       }
     }
   }
 }
 std::cout<<"medium profiles="<<profiles<<" rows="<<rows[0]<<","<<rows[1]<<" survivors="<<survivors[0]<<","<<survivors[1]<<'\n';
 assert(survivors[0]+survivors[1]==0);
}

void small_lifts(){
 I rows=0,passed=0,minimum_four=100;
 for(I M=2;M<100;M+=2)for(I m=2;m<=20;++m){
   if(F(m)<=M/2+1||F(m-1)>=M)continue;
   for(I h=2;h<M;h+=2)if(M%h==0){
     I q=M/h;
     for(I a=0;a<=std::min(m,h-2);++a){
       if(F(a)>=h||q*F(a)>=F(m))continue;
       ++rows;
       I c=std::max(I(0),m-a-2), z=std::max(c+1,Q(c,h)),B=std::max(F(a),h/2);
       if(z>=q||h*z+(q-z)*B>=F(m))continue;
       ++passed;
       assert((h==2&&a==0)||(h==4&&a==2));
       if(h==4)minimum_four=std::min(minimum_four,m);
     }
   }
 }
 assert(minimum_four==11);
 std::cout<<"small cost-two rows="<<rows<<" possible="<<passed<<" minimum m for (h,a)=(4,2)="<<minimum_four<<'\n';
}

using U=std::uint64_t;
using Vec=std::vector<int>;
// Every partition of the prime exponent gives one primary group type.
void partitions(int remaining,int maxpart,Vec &parts,std::vector<Vec>&out){
 if(!remaining){out.push_back(parts);return;}
 for(int j=std::min(remaining,maxpart);j>=1;--j){parts.push_back(j);partitions(remaining-j,j,parts,out);parts.pop_back();}
}
std::vector<Vec> group_types(int n){
 std::vector<Vec> groups(1);
 for(int p=2;p<=n;++p)if(n%p==0){
   int exponent=0;while(n%p==0){n/=p;++exponent;}
   std::vector<Vec> types;Vec tmp;partitions(exponent,exponent,tmp,types);
   std::vector<Vec> combined;
   for(const auto&g:groups)for(const auto&t:types){
     Vec out=g;for(int e:t){int q=1;for(int i=0;i<e;++i)q*=p;out.push_back(q);}combined.push_back(out);
   }
   groups=std::move(combined);
 }
 return groups;
}
struct Group {
 int q;
 Vec moduli,dirs;
 U full;
 std::vector<Vec> add;
 std::vector<std::array<std::array<U,256>,7>> table;
 explicit Group(const Vec& factors):q(std::accumulate(factors.begin(),factors.end(),1,std::multiplies<int>())),moduli(factors),full((U(1)<<q)-1),add(q,Vec(q)),table(q){
   assert(1<=q&&q<=49);
   for(int a=0;a<q;++a)for(int b=0;b<q;++b){int x=a,y=b,v=0,mult=1;for(int p:moduli){v+=mult*((x%p+y%p)%p);mult*=p;x/=p;y/=p;}add[a][b]=v;}
   for(int a=1;a<q;++a){int inv=0;while(add[a][inv]!=0)++inv;if(a<inv)dirs.push_back(a);}
   for(int a=0;a<q;++a)for(int k=0;k<(q+7)/8;++k){
     for(int mask=0;mask<256;++mask){U ans=0;for(int b=0;b<8;++b)if((mask>>b&1)&&8*k+b<q)ans|=U(1)<<add[a][8*k+b];table[a][k][mask]=ans;}
   }
 }
 U shift(U bits,int a)const{
   if(a==0)return bits;
   if(moduli.size()==1)return ((bits<<a)|(bits>>(q-a)))&full;
   U ans=0;for(int k=0;k<(q+7)/8;++k){ans|=table[a][k][bits&255];bits>>=8;}return ans;
 }
};
struct Counter {
 I profiles=0,nodes=0,pruned=0,leaves=0,fail=0;
};
void search(const Group &g,const Vec&weights,int threshold,int i,int begin,U used,U A,U Y,Counter &ct){
 ++ct.nodes;
 if(__builtin_popcountll(Y)>=threshold){++ct.pruned;return;}
 if(i==int(weights.size())){++ct.leaves;if(A==g.full)++ct.fail;return;}
 int w=weights[i];
 // Canonical increasing indices only among consecutive equal weights.
 for(int j=begin;j<int(g.dirs.size());++j){
   if(used&(U(1)<<j))continue;
   U AA=A,YY=Y;
   int ka=0,a=g.dirs[j];
   for(int k=1;k<=w;++k){ka=g.add[ka][a];U shifted=g.shift(A,ka);AA|=shifted;YY|=g.shift(Y,ka);if(w>=3&&k<w)YY|=shifted;}
   int next=(i+1<int(weights.size())&&weights[i+1]==w)?j+1:0;
   // If not enough unused larger indices remain for this weight, this branch has no completion.
   int need=0;for(int l=i+1;l<int(weights.size())&&weights[l]==w;++l)++need;
   if(need>0){int available=0;for(int l=j+1;l<int(g.dirs.size());++l)if(!(used&(U(1)<<l)))++available;if(available<need)continue;}
   search(g,weights,threshold,i+1,next,used|(U(1)<<j),AA,YY,ct);
 }
}
void small_groups(){
 Counter ct[2];
 for(int M=4;M<100;M+=2)for(const Vec&moduli:group_types(M/2)){
   Group g(moduli);assert(g.q==M/2);
   Counter &out=ct[(M%4==0)?0:1];
   for(int m=4;m<=19;++m){
     if(F(m)<=M/2+1||F(m-1)>=M)continue;
     I D=std::max(I(1),M-F(m)+1),v2=2*m-3-4*D;
     if(v2<0)continue;
     for(int r=0;4*r<=m;++r)for(int j=0;4*r+3*j<=m;++j)for(int s=0;4*r+3*j+2*s<=m;++s){
       int b=m-4*r-3*j-2*s,v=j+2*s+b;
       if(v*v>v2||r+j+s+b>int(g.dirs.size()))continue;
       int d=(m-v)/2;
       if(d<2)continue;
       I z=F(d-1)+F(m-d-1)-1;
       if(z>=g.q||g.q+z>=F(m)||g.q-z<D)continue;
       Vec weights;weights.insert(weights.end(),r,4);weights.insert(weights.end(),j,3);weights.insert(weights.end(),s,2);weights.insert(weights.end(),b,1);
       ++out.profiles;
       int threshold=std::min<I>(g.q,F(m)-g.q);
       assert(threshold>0);
       search(g,weights,threshold,0,0,0,1,0,out);
     }
   }
 }
 for(int i=0;i<2;++i){
   std::cout<<"small "<<(i==0?"M divisible by 4":"M=2 mod 4")<<" profiles="<<ct[i].profiles<<" nodes="<<ct[i].nodes<<" pruned="<<ct[i].pruned<<" terminal="<<ct[i].leaves<<" survivors="<<ct[i].fail<<'\n';
   assert(ct[i].fail==0);
 }
}
int main(){small_lifts();medium();small_groups();}
