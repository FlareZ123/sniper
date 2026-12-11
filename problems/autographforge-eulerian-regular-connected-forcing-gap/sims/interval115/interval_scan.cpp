#include <bits/stdc++.h>
using namespace std; using U=uint32_t;
int n; U all; vector<U>a; string word; long long ct,gaps,gaps71; int maxgap; string maxword;
bool connected(U s){U b=s&-s,t=b;while(t){U q=0;for(U x=t;x;x&=x-1)q|=a[__builtin_ctz(x)];t=q&s&~b;b|=t;}return b==s;}
bool total(U s){for(U x=s;x;x&=x-1)if(!(a[__builtin_ctz(x)]&s))return false;return true;}
void eval(){ct++;int l=0,h=0;fill(a.begin(),a.end(),0);for(char ch:word){if(ch=='O'){for(int i=l;i<h;i++){a[i]|=1u<<h;a[h]|=1u<<i;}h++;}else l++;}
 vector<uint8_t>w(all+1);w[all]=1;int zz=n,tt=n,cc=n;U zs=all,ts=all,cs=all;for(U s=all;s;s--){int pc=__builtin_popcount(s);U r=all^s;if(!w[s])for(U x=s;x;x&=x-1){U t=a[__builtin_ctz(x)]&r;if(t&&!(t&(t-1))&&w[s|t]){w[s]=1;break;}}if(!w[s])continue;if(pc<zz){zz=pc;zs=s;}if(pc<tt&&total(s)){tt=pc;ts=s;}if(pc<cc&&connected(s)){cc=pc;cs=s;}}
 if(5*cc+2>6*tt){gaps71++;if(gaps71==1)cout<<"TOUCH71 "<<n<<" "<<word<<" Z="<<zz<<" Zt="<<tt<<" Zc="<<cc<<endl;}
 if(cc>tt){gaps++;if(cc-tt>maxgap){maxgap=cc-tt;maxword=word;cout<<"GAP "<<n<<" "<<word<<" Z="<<zz<<" Zt="<<tt<<" Zc="<<cc<<" masks "<<zs<<","<<ts<<","<<cs<<endl;}}
}
void rec(int o,int c,U bits){if(o==n&&c==n){eval();return;}int q=o-c,p=(o+c)&1;if(o<n){word+='O';rec(o+1,c,bits|(U(p)<<q));word.pop_back();}if(q&&int(bits&1)!=p && (o==n||q>=3)){word+='C';rec(o,c+1,bits>>1);word.pop_back();}}
int main(int argc,char**argv){for(n=(argc>2?atoi(argv[2]):3);n<=atoi(argv[1]);n++){a.resize(n);all=(1u<<n)-1;ct=gaps=gaps71=maxgap=0;rec(0,0,0);cout<<"N "<<n<<" COUNT "<<ct<<" GAP "<<gaps<<" TOUCH71 "<<gaps71<<" MAX "<<maxgap<<endl;}}
