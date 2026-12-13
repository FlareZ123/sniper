// Exact weak-root-survival recurrence for the compressed girth-six model.
// Input one parent-incidence pattern per line; 6-bit masks, 4--12 leaves.
// 128-bit counts are sufficient because at most 24 labels are permuted.
#include <bits/stdc++.h>
using namespace std; using U=__uint128_t; using M=uint32_t;
string str(U x){if(!x)return "0";string s;while(x){s.push_back('0'+x%10);x/=10;}reverse(s.begin(),s.end());return s;}
int pc(M x){return __builtin_popcount(x);} int idx(M x){return __builtin_ctz(x);} M bit(int x){return M(1)<<x;}
U fact[25];
struct Solver{
 int n,L; M D1=14,D2=1008,leaves,ext; vector<M>N;M child[4];int par[10]; unordered_map<uint64_t,U>memo;size_t calls=0;
 Solver(vector<int> pat){L=pat.size();int e=0;for(int z:pat)e=max(e,3-pc(z));n=10+L+e;leaves=((bit(L)-1)<<10);ext=((bit(e)-1)<<(10+L));N.resize(n);for(int i=1;i<=3;i++){child[i]=bit(4+2*(i-1))|bit(5+2*(i-1));par[4+2*(i-1)]=par[5+2*(i-1)]=i;}
 for(int j=0;j<L;j++)N[10+j]=(M(pat[j])<<4)|((bit(3-pc(pat[j]))-1)<<(10+L));
 }
 U solve(M S,M b2,M b1){calls++;int orig=pc(S); // remove labels which no longer influence any future message
 M relevant2=0;for(int i=1;i<=3;i++)if(S&bit(i))relevant2|=child[i];
 M z=S&leaves,used=0;while(z){int i=idx(z);z&=z-1;if((N[i]&S)!=N[i]||!(N[i]&relevant2))S&=~bit(i);else used|=N[i];}
 S&=~((ext|D2)&~(used|relevant2));b2&=S;b1&=S;
 int k=pc(S);U mult=fact[orig]/fact[k];if(!(S&D1))return fact[orig];
 uint64_t key=uint64_t(S)|(uint64_t(b2>>4)<<n)|(uint64_t(b1>>1)<<(n+6));auto it=memo.find(key);if(it!=memo.end())return it->second*mult;
 U ans=fact[k-1];M rem=S&~M(1);
 while(rem){int i=idx(rem);M x=bit(i);rem^=x;M T=S^x,a=b2&T,b=b1&T;
 if(x&leaves){ // all retained leaves have no earlier threshold
 a|=N[i]&D2&T;
 }else if(x&D2){if(!(b2&x))b|=bit(par[i])&T;}
 else if(x&D1){int raw=2-pc(child[i]&S);if(raw==0||(raw==1&&!(b1&x)))continue;}
 ans+=solve(T,a,b);
 }
 memo.emplace(key,ans);return ans*mult;
 }
};
int main(int argc,char**argv){fact[0]=1;for(int i=1;i<25;i++)fact[i]=fact[i-1]*i;int minL=argc>1?atoi(argv[1]):0,maxL=argc>2?atoi(argv[2]):12;string line;int j=0,bad=0;long double maxp=0;while(getline(cin,line)){istringstream ss(line);vector<int>a;int z;while(ss>>z)a.push_back(z);j++;if(a.empty()||a.size()<minL||a.size()>maxL)continue;Solver s(a);auto num=s.solve(bit(s.n)-1,0,0),den=fact[s.n];long double p=(long double)num/(long double)den;if(p>maxp)maxp=p;if(5*num>=2*den)bad++;
 cout<<j<<" "<<a.size()<<" "<<str(num)<<"/"<<str(den)<<" "<<setprecision(12)<<p<<" states "<<s.memo.size()<<" calls "<<s.calls<<" pattern "<<line<<"\n";cout.flush();}
 cerr<<"max "<<setprecision(12)<<maxp<<" bad "<<bad<<"\n";
}
