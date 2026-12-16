#include <bits/stdc++.h>
using namespace std; using U=uint64_t;
int m,n,t; U label[16][16]; unordered_set<U> fixed_counts, all; int c[16]; uint64_t leaves=0,total=0,passed=0,fp=0,fn=0;uint64_t byk[16]={};
int mod(int a){a%=m;return a<0?a+m:a;}
void go(int i,unsigned available,U code){
 if(i==n){fixed_counts.insert(code);++leaves;return;}
 unsigned rem=available;
 while(rem){unsigned bit=rem&-rem;rem^=bit;int j=__builtin_ctz(bit);go(i+1,available^bit,code+label[i][j]);}
}
unsigned sums(int p,int k){
 unsigned dp[16]={};dp[0]=1;unsigned mask=(1u<<m)-1;int seen=0;
 for(int i=0;i<m;i++)for(int h=0;h<c[p*m+i];h++){
  ++seen;for(int z=min(k,seen);z>=1;--z){unsigned q=dp[z-1];dp[z]|=((q<<i)|(q>>(m-i)))&mask;}
 }
 return dp[k];
}
bool signedtest(){
 int sr=0,sa=0,r=0;for(int i=0;i<m;i++){sr+=i*c[i];sa+=i*c[m+i];r+=c[m+i];}
 if(r&1)return false;int k=r/2;
 if(k==0)return sr%m==0;if(k==m)return sa%m==0;
 auto S=sums(0,m-k), A=sums(1,k);
 for(int s=0;s<m;s++)if((S>>s)&1)for(int a=0;a<m;a++)if((A>>a)&1)if(mod(sr-2*s+2*a-sa+k*t)==0)return true;
 return false;
}
void enumc(int i,int rem,U code){
 if(i==n-1){c[i]=rem;code|=U(rem)<<(4*i);++total;bool actual=all.count(code), pred=signedtest();passed+=pred;if(actual&&!pred){++fn;}if(pred&&!actual){++fp;++byk[accumulate(c+m,c+n,0)/2];if(fp<=12){cerr<<"falsepositive";for(int j=0;j<n;j++)cerr<<" "<<c[j];cerr<<"\n";}}return;}
 for(int z=0;z<=rem;z++){c[i]=z;enumc(i+1,rem-z,code|(U(z)<<(4*i)));}
}
int main(int argc,char**argv){m=atoi(argv[1]);n=2*m;t=argc>2?atoi(argv[2]):0;assert(n<=14);
 for(int i=0;i<n;i++)for(int j=0;j<n;j++){int p=i/m,q=j/m,x=i%m,y=j%m;int l=p==q?mod(y-x):m+mod(y+x-(p?t:0));label[i][j]=1ULL<<(4*l);}
 fixed_counts.reserve(2000000);go(1,((1u<<n)-1)^1u,1);cerr<<"fixed_counts leaves "<<leaves<<" unique "<<fixed_counts.size()<<"\n";
 all.reserve(fixed_counts.size()*2);
 for(U v:fixed_counts)for(int g=0;g<n;g++){
   U w=0;for(int a=0;a<n;a++){int gp=g/m,ap=a/m;int x=mod(g%m+(gp?-(a%m):a%m)+(gp&&ap?t:0));int dest=(gp^ap)*m+x;w|=((v>>(4*a))&15ULL)<<(4*dest);}
   all.insert(w);
 }
 cerr<<"total actual "<<all.size()<<"\n";
 enumc(0,n,0);
 cout<<"m="<<m<<" t="<<t<<" fixed_leaves="<<leaves<<" fixed_unique="<<fixed_counts.size()<<" all="<<all.size()<<" total="<<total<<" signed="<<passed<<" false_positive="<<fp<<" false_negative="<<fn<<"\n";
 for(int k=0;k<=m;k++)if(byk[k])cout<<"k="<<k<<" fp="<<byk[k]<<"\n";
}
