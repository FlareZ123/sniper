#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <unordered_map>
#include <vector>
using namespace std;
using Key=uint64_t;
struct Solver {
 vector<int> p,begin,end,word;
 int n,teams;
 unordered_map<Key,int> seen;
 long long edges=0;
 Solver(vector<int> a):p(a),n(a.size()){
  assert(n<=16);sort(p.begin(),p.end());for(int i=0;i<n;){int j=i+1;while(j<n&&p[j]==p[i])j++;begin.push_back(i);end.push_back(j);i=j;}teams=begin.size();for(int x:p)assert(x>=1&&x<=16);
 }
 using S=array<unsigned char,16>;
 Key pack(const S& s){Key k=0;for(int i=0;i<n;i++)k=(k<<4)|s[i];return k;}
 S step(S s,int t){int b=begin[t],e=end[t];assert(s[b]==0);for(int i=0;i<n;i++)if(s[i])s[i]--;for(int i=b;i<e-1;i++)s[i]=s[i+1];s[e-1]=p[b]-1;return s;}
 void validate(){assert(!word.empty());for(int t=0;t<teams;t++){int a=p[begin[t]],x=end[t]-begin[t],h=word.size();for(int i=0;i<h;i++){int c=0;for(int j=0;j<a;j++)c+=word[(i+j)%h]==t;assert(c<=x);}}}
 // Exact future-capacity bound: if any h needs all available capacity,
 // a choice now must not decrease capacity in the next h slots.
 unsigned allowed(const S&s){const int H=120;int ev[H+1]={};for(int i=0;i<n;i++)for(int j=max(0,(int)s[i]-1)+1;j<=H;j+=p[i])ev[j]++;unsigned mask=(1u<<teams)-1;int c=0;for(int h=1;h<=H;h++){c+=ev[h];if(c<h)return 0;if(c==h)for(int t=0;t<teams;t++)if(h%p[begin[t]])mask&=~(1u<<t);}return mask;}
 bool dfs(bool prune){struct Frame{S s;unsigned left;Key k;};vector<Frame> stack;
  auto push=[&](S s){unsigned mask=prune?allowed(s):(1u<<teams)-1;for(int i=0;i<teams;i++)if(s[begin[i]])mask&=~(1u<<i);Key k=pack(s);seen[k]=stack.size();stack.push_back({s,mask,k});};
  push(S{});while(!stack.empty()){Frame& f=stack.back();if(!f.left){seen[f.k]=-1;stack.pop_back();if(!word.empty())word.pop_back();continue;}
  int t=__builtin_ctz(f.left);f.left&=f.left-1;S s=step(f.s,t);Key k=pack(s);edges++;auto it=seen.find(k);if(it!=seen.end()){if(it->second>=0){word.push_back(t);word.erase(word.begin(),word.begin()+it->second);validate();return true;}continue;}
  word.push_back(t);push(s);if(seen.size()%1000000==0)cerr<<"states "<<seen.size()<<" edges "<<edges<<" depth "<<stack.size()<<endl;}
 return false;
 }
};
int main(){
 for(int n=2;n<=8;n++){
  vector<int>a;long long cases=0,yes=0,no=0,states=0;
  auto go=[&](auto&& self,int p)->void{
   if(a.size()==(size_t)n){int s=count(a.begin(),a.end(),n-1),r=n-s,d=max(0,a.back()-n);bool pred=r<=1||s>=(r-1)*d;
    Solver sol(a);bool actual=sol.dfs(false);if(pred!=actual){for(int x:a)cerr<<x<<",";cerr<<" pred "<<pred<<" actual "<<actual<<endl;abort();}
    ++cases;if(actual)++yes;else ++no;states+=sol.seen.size();return;}
   for(int q=p;q<=2*n-1;q++){a.push_back(q);self(self,q);a.pop_back();}
  };go(go,n-1);cout<<"N "<<n<<" cases "<<cases<<" cover "<<yes<<" noncover "<<no<<" states "<<states<<endl;
 }
}
