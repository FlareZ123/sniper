from pathlib import Path
from hashlib import sha1
import sys

def git_blob(data):
    return sha1(b'blob '+str(len(data)).encode()+b'\0'+data).hexdigest()

source=Path(sys.argv[1] if len(sys.argv)>1 else 'geodesic-middle-agent57.cpp').read_bytes()
assert git_blob(source)=='961d9805db372a849eba7bed8b2d99e6f5af1ac1'
s=source.decode()
pos=s.index('struct Cut{')
s=s[:pos]+r'''
// A joint third-layer bound indexed by the exact first transition's signature.
using Key=tuple<int,int,int>;
struct Sig { Key key; vector<pair<int,int>> hist; };
struct ThirdData {
 int n;Bound&B;
 using Caps=map<Key,vector<I>>;
 vector<vector<vector<Caps>>> tab;
 ThirdData(int n,Bound&B,LData&L):n(n),B(B),tab(n){
  for(int a=1;a<n;a++){tab[a].resize(n-a);for(int b=1;b<n-a;b++){
   if(a>5||b>6||L.exact[a][b].empty())continue;
   // Enumerate first-layer matrices modulo columns, then deduplicate pair histograms.
   int Q=(b+1)*(b+1)*(b+1);vector<tuple<int,int,int>> types;
   vector<int> typ(Q,-1);auto idx=[&](int u,int w,int c){return (u*(b+1)+w)*(b+1)+c;};
   for(int u=0;u<=b;u++)for(int w=u;u+w<=b;w++)for(int c=0;u+w+c<=b;c++){
    typ[idx(u,w,c)]=types.size();types.push_back({u,w,c});}
   map<Key,vector<vector<int>>> hists;vector<int> masks;
   function<void(int,int,int,int,bool)> rec=[&](int left,int lo,int S,int h,bool cf){
    if(!left){vector<int> hist(types.size());bool rf=false;
     for(int x=0;x<a;x++)for(int y=x+1;y<a;y++){
      int u=0,w=0,c=0;for(int z:masks){int X=(z>>x)&1,Y=(z>>y)&1;u+=X&&!Y;w+=Y&&!X;c+=X&&Y;}
      if(u>w){swap(u,w);}hist[typ[idx(u,w,c)]]++;rf|=c==0;
     }hists[{S,h,int(rf)+2*int(cf)}].push_back(move(hist));return;
    }
    for(int z=lo;z<(1<<a);z++){bool cc=cf;for(int t:masks)cc|=(z&t)==0;masks.push_back(z);int k=__builtin_popcount((unsigned)z);rec(left-1,z,S+k,min(h,k),cc);masks.pop_back();}
   };rec(b,1,0,a,false);
   vector<Sig> sig;
   for(auto &[key,hs]:hists){sort(hs.begin(),hs.end());hs.erase(unique(hs.begin(),hs.end()),hs.end());for(auto &h:hs){Sig z{key,{}};for(int i=0;i<(int)h.size();i++)if(h[i])z.hist.push_back({i,h[i]});sig.push_back(move(z));}}
   int dmax=min(8,n-1-a-b);tab[a][b].resize(dmax+1);
   for(int d=1;d<=dmax;d++){
    int M=d*(b-1),rem=n-1-a-b-d;
    vector<vector<I>> V(types.size(),vector<I>(M+1));
    for(int k=0;k<(int)types.size();k++){
     auto [u,w,c]=types[k];auto &v=V[k];I cap=B.P2[n-1-a-c];I old=0;
     for(int i=0;i<=rem+d;i++){old=max(old,(1+u*B.F[i])*(1+w*B.F[rem+d-i]));}cap=min(cap,old);
     for(int x=0;x<=d;x++)for(int y=0;x+y<=d;y++){
      if((!u&&x)||(!w&&y)){continue;}int miss=(w+c)*x+(u+c)*y;if(miss>M)continue;
      I z=0;for(int i=0;i<=rem;i++)z=max(z,(1+u+u*x*B.F[i])*(1+w+w*y*B.F[rem-i]));
      v[miss]=max(v[miss],min(z,cap));
     }
     for(int m=1;m<=M;m++)v[m]=max(v[m],v[m-1]);
    }
    auto &dst=tab[a][b][d];
    for(auto &z:sig){auto &v=dst[z.key];if(v.empty())v.resize(M+1);for(int m=0;m<=M;m++){I q=0;for(auto [k,t]:z.hist)q+=t*V[k][m];v[m]=max(v[m],q);}}
   }
  }}
 }
 const vector<I>* get(int a,int b,int d,Key key)const{
  if(d>=(int)tab[a][b].size()){return nullptr;}auto &t=tab[a][b][d];auto it=t.find(key);if(it==t.end())return nullptr;return &it->second;
 }
};

''' + s[pos:]
s=s.replace('LData* L=nullptr;','LData* L=nullptr;ThirdData* T=nullptr;')
old='''if(!L->exact[a][b].empty()){for(auto &z:L->exact[a][b])if((z.flag&(f&3))==(f&3)&&z.S<=hi)test(z.S,z.h,z.cap);}'''
new=r'''if(!L->exact[a][b].empty()){
     for(auto &z:L->exact[a][b])if((z.flag&(f&3))==(f&3)&&z.S<=hi){
      if(!T||1+a+b==n){test(z.S,z.h,z.cap);continue;}
      int S=z.S,h=z.h,H=S-h;
      I R=min(1+r,1+a+eval(v,S,H));I IC=min(z.cap,g);if(R+IC<th)continue;
      for(int d=1;d<=n-1-a-b;d++){
       int ff=flags(1+a+b,b,d,D);bool rr=ff&1,cc=ff&2,ii=ff&4;if(b==1&&ff)continue;if(d==1&&cc)continue;
       auto &w=dp[1+a+b+d][d];if(w.empty())continue;
       int mn=max({ii?1:0,rr?d:0,cc?b:0}),mx=d*(b-1);
       auto *q=T->get(a,b,d,{S,h,z.flag});if(!q)mx=min(mx,mn); // no joint cap: smallest deficit maximizes rooted cap
       for(int m=mn;m<=mx;m++){
        int s3=d*S-h*m,t3=(d-1)*S;
        if(rr&&cc){s3=min(s3,S+(d-2)*H);t3=min(t3,(d-1)*H);}
        else if(rr){s3=min(s3,d*H);t3=min(t3,(d-1)*H);}
        else if(cc){s3=min(s3,(d-1)*S);t3=min(t3,(d-2)*S+H);}
        else if(ii)s3=min(s3,(d-1)*S+H);
        t3=min(t3,s3-h);if(s3<d*h||t3<(d-1)*h)continue;
        I R3=min(R,1+a+S+eval(w,s3,t3));I I3=q?min(IC,(*q)[m]):IC;
        if(R3+I3>=th)res=max(res,R3);
       }
      }
     }
    }'''
assert old in s;s=s.replace(old,new)
old='''if(v>=d){if(L)return false;L=new LData(n,B);v=rootbound(d);cout<<" local="<<dec(v);if(v>=d){delete L;L=nullptr;return false;}}'''
new='''if(v>=d){if(!L){L=new LData(n,B);v=rootbound(d);cout<<" local="<<dec(v);}if(v>=d&&!T){T=new ThirdData(n,B,*L);v=rootbound(d);cout<<" third="<<dec(v);}if(v>=d){delete T;T=nullptr;delete L;L=nullptr;return false;}}'''
assert old in s;s=s.replace(old,new).replace('delete L;L=nullptr;return true;','delete T;T=nullptr;delete L;L=nullptr;return true;')
assert git_blob(s.encode())=='1ba93f91b31cf0d0a38dcb63d167ea91bd2c5f12'
Path(sys.argv[2] if len(sys.argv)>2 else 'geodesic-third-agent57.cpp').write_text(s)
