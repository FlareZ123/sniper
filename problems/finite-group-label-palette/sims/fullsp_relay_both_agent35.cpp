// Check both odd/even rigid relay series operations AGAINST the already certified full-SP families.
// Any failure is an invariant failure only, not a graph obstruction.
#define main ordinary_fullsp_verifier_main
#include "fullsp_verify_agent35.cpp"
#undef main
array<array<int,4096>,2> rl,rr;
bool thin(Mask const&m,bool right){for(U a:m)if(a&(right?0xcccc:0xff00))return false;return true;}
K relaykey(K a,K b){return {a.p,b.q,a.m,b.n,(a.c+b.c)%2,0,a.g&&b.g,(a.k+b.k+2)%modk,(a.a+b.a+a.c*b.k)%2,(a.b+b.b+a.c*b.k+1-pi)%2,a.f||b.f};}
array<Mask,2> relay(Mask const&A,Mask const&B,int todo){
 array<Mask,2> out{};
 for(int nu=0;nu<2;nu++)if(todo>>nu&1)
 for(int u=0;u<4;u++)for(int x=0;x<2;x++)for(int y=0;y<2;y++){
   bool allowed=false;
   if(!pi){for(int v=1;v<=3;v++)if(x==y&&mod4(1+x+y+2*nu+v)==u)allowed=true;}
   else for(int t=0;t<2;t++){int center=mod4(1+x+y+t+2*nu),leaf=mod4(t+2*(1-nu));if(center==u&&center!=leaf)allowed=true;}
   if(!allowed)continue;
   for(int s=0;s<4;s++)for(int t=0;t<4;t++){
     U aa=A[4*s+u],bb=B[4*u+t];
     int inner=(bb>>(4*y))&15;if(!inner)continue;
     for(int a=0;a<4;a++)if(aa>>(4*a+x)&1)out[nu][4*s+t]|=inner<<(4*a);
   }
 }
 return out;
}
bool rcheck(int ia,int ib,K a,K b,int todo,Stats&st){
 auto const&A=tree[ia],&B=tree[ib];++st.blocks;auto z=relay(A.lower,B.lower,todo);int rem=0;
 for(int l=0;l<2;l++)if(todo>>l&1){if(cover(0,relaykey(a,b),z[l]))st.pairs+=uint64_t(A.count)*B.count;else rem|=1<<l;}
 if(!rem)return true;
 if(A.left<0&&B.left<0){cerr<<"RELAY_UNCOVERED keys="<<encode(a)<<","<<encode(b)<<" loops="<<rem<<"\n";return false;}
 if(choose(A,B))return rcheck(A.left,ib,a,b,rem,st)&&rcheck(A.right,ib,a,b,rem,st);
 return rcheck(ia,B.left,a,b,rem,st)&&rcheck(ia,B.right,a,b,rem,st);
}
int main(int argc,char**argv){
 require(argc>=3,"usage: relay_verify cert parity");pi=stoi(argv[2]);require(pi==0||pi==1,"parity");modk=pi?4:2;ifstream f(argv[1]);string line;getline(f,line);int p0,round;long long ns,np;unsigned long long nt;require(sscanf(line.c_str(),"DONE pi=%d S=%lld P=%lld tests=%llu round=%d",&p0,&ns,&np,&nt,&round)==5&&p0==pi,"header");
 array<long long,2> counts{};
 while(getline(f,line)){istringstream in(line);char c;int key;require(bool(in>>c>>key)&&(c=='S'||c=='P')&&key>=0&&key<4096,"row key");K k=decode(key);require(encode(k)==key&&(!k.d||(k.c&&k.g))&&k.k<modk&&(k.p+k.q+pi*k.k)%2==0,"metadata");int kind=c=='S'?0:1;Mask m{};for(U&v:m){int x;require(bool(in>>x)&&x>=0&&x<=65535,"row");v=x;}string extra;require(!(in>>extra),"extra");fam[kind][key].push_back(m);++counts[kind];}
 require(counts[0]==ns&&counts[1]==np,"count");tree.reserve(6*(ns+np));long long left=0,right=0;
 for(int kind=0;kind<2;kind++)for(int k=0;k<4096;k++){root[kind][k]=build(fam[kind][k],0,fam[kind][k].size());K a=decode(k);vector<Mask> vl,vr;for(auto const&m:fam[kind][k]){if(a.q==1&&thin(m,true))vl.push_back(m);if(a.p==1&&thin(m,false))vr.push_back(m);}left+=vl.size();right+=vr.size();rl[kind][k]=build(vl,0,vl.size());rr[kind][k]=build(vr,0,vr.size());}
 cerr<<"restricted thin-end mask counts left="<<left<<" right="<<right<<"\n";
 struct Job{int mode,a,b;uint64_t count;};vector<Job> jobs;uint64_t expected=0;
 // P-P first pair, S-P subsequent series pair; exact thin physical ends.
 for(int mode=0;mode<2;mode++)for(int a=0;a<4096;a++)if(rl[mode][a]>=0)for(int b=0;b<4096;b++)if(rr[1][b]>=0){K A=decode(a),B=decode(b);if(A.n+B.m>1||!(A.g||B.g))continue;uint64_t n=2ull*tree[rl[mode][a]].count*tree[rr[1][b]].count;jobs.push_back({mode,a,b,n});expected+=n;}
 sort(jobs.begin(),jobs.end(),[](auto a,auto b){return a.count>b.count;});cerr<<"relay key jobs="<<jobs.size()<<" obligations="<<expected<<"\n";
 // Check sequentially to report the first genuine mask-level gap deterministically.
 Stats st;for(size_t i=0;i<jobs.size();i++){auto j=jobs[i];if(!rcheck(rl[j.mode][j.a],rr[1][j.b],decode(j.a),decode(j.b),3,st)){cerr<<"OLD INVARIANT NOT RELAY CLOSED, mode="<<j.mode<<", not a graph counterexample\n";return 2;}if(i%10000==0)cerr<<"relay jobs "<<i<<"/"<<jobs.size()<<" pairs="<<st.pairs<<"\n";}
 require(st.pairs==expected,"relay accounting");cout<<"RELAY VERIFIED pi="<<pi<<" binary="<<st.pairs<<" blocks="<<st.blocks<<"\n";
}
