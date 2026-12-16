from pathlib import Path
s=Path('wide14.cpp').read_text()
s=s.replace('ll apNodes,freeNodes,nTransfer;','ll apNodes,freeNodes,nTransfer,nAnchors;')
# Modify row packing to condition on exact anchor rows/used colors.
s=s.replace('int BL[N];S rows[MAXP];','int BL[N];S rows[MAXP];int anchorCount=0,anchorRows[3],anchorUsed=0;')
a='''for(int a=0;a<p;a++){auto bad=rows[a]&~possible;int e=max(pop(bad),N-pop(rows[a]&chosen)-q);assert(0<=e&&e<=N);eh[e]++;int mask=0;if(bad.none()){zero++;continue;}for(int j=0;j<N;j++)if(bad[(a+BL[j])%p])mask|=1<<j;if(!(mask&(mask-1)))S|=mask;else have[mask]=true;}
 int need=m,tot=0;for(int e=0;e<=N&&need;e++){int u=min(need,eh[e]);tot+=e*u;need-=u;}if(tot>N)return false;
 int single=pop(U(S));need=m-zero-single;if(need<=0)return true;if(2*need>N-single)return false;int lim=N-single-2*(need-1);'''
b='''for(int a=0;a<p;a++){bool fixed=false;for(int i=0;i<anchorCount;i++)if(a==anchorRows[i])fixed=true;if(fixed)continue;auto bad=rows[a]&~possible;int e=max(pop(bad),N-pop(rows[a]&chosen)-q);assert(0<=e&&e<=N);int mask=0;for(int j=0;j<N;j++)if(bad[(a+BL[j])%p])mask|=1<<j;if(mask&anchorUsed)continue;eh[e]++;if(!mask){zero++;continue;}if(!(mask&(mask-1)))S|=mask;else have[mask]=true;}
 int need=m-anchorCount,tot=pop(U(anchorUsed));for(int e=0;e<=N&&need;e++){int u=min(need,eh[e]);tot+=e*u;need-=u;}if(need||tot>N)return false;
 int single=pop(U(S)),free=N-pop(U(anchorUsed));need=m-anchorCount-zero-single;if(need<=0)return true;if(2*need>free-single)return false;int lim=free-single-2*(need-1);'''
assert a in s;s=s.replace(a,b).replace('return pack(((1<<N)-1)^S,need);','return pack(((1<<N)-1)^S^anchorUsed,need);')
# Refactor fixed seed search for any compulsory chosen set and forbidden points.
start=s.index('void xsearch(S B,S B0,const Case&q,int lowE)')
end=s.index('// A parallelogram',start)
s=s[:start]+r'''void fixedsearch(S B,S seedset,S forbidden,const Case&q,int lowE){
 // The caller has already installed B, rows, weights, and exact anchor masks.
 assert((seedset&forbidden).none());if(pop(seedset)>q.x||pop(forbidden)>p-q.x)return;
 int K=b2(q.x)-q.r*(q.x-N+2);chosen=seedset;fill(corr,corr+MAXP,0);int E=0;auto seed=points(seedset);for(int i=0;i<(int)seed.size();i++)for(int j=0;j<i;j++){int d=cls(seed[i]-seed[j]);if(ww[d])corr[d]++,E+=ww[d];else K--;}
 if(K<0)return;order.clear();for(int x=0;x<p;x++)if(!chosen[x]&&!forbidden[x]){co[x]=we[x]=0;for(int y:seed){int d=cls(x-y);co[x]+=!ww[d];we[x]+=ww[d];}if(co[x]<=K)order.push_back(x);}sort(order.begin(),order.end(),[](int a,int b){return co[a]!=co[b]?co[a]>co[b]:(we[a]!=we[b]?we[a]<we[b]:a<b);});nSearch++;xdfs(0,q.x-pop(seedset),K,E,lowE);
}
void xsearch(S B,S B0,const Case&q,int lowE){cur=q;curB=B;auto b=points(B);copy(b.begin(),b.end(),BL);for(int a=0;a<p;a++)rows[a]=rot(B,a);weights=hist(B,ww);ds.clear();for(int d=1;d<=half;d++)if(ww[d])ds.push_back(d);for(int j=0;j<=q.x;j++){int s=min(j,p-j),base=j-s;EU[j]=0;for(int i=0;i<(int)weights.size();i++)EU[j]+=weights[i]*(base+max(0,s-i-1));}
 S bad0=B^B0;int e0=pop(bad0);assert(e0<=1);int used0=0;for(int i=0;i<N;i++)if(bad0[BL[i]])used0|=1<<i;
 // A second anchor outside the h best overlaps has deficit <=1 because
 // h+floor((N-e0)/2)<m. In the all-one branch every row has deficit 1.
 int h=e0?q.m-1:q.m-(N-e0)/2-1;assert(h>=1&&h<q.m);
 vector<int> shifts;for(int a=1;a<p;a++)shifts.push_back(a);
 sort(shifts.begin(),shifts.end(),[&](int a,int b){int x=pop(rows[a]&B0),y=pop(rows[b]&B0);return x!=y?x>y:a<b;});
 for(int pos=h-1;pos<(int)shifts.size();pos++){int a=shifts[pos];S row=rows[a];int forced=pop(row&bad0);if(forced>1)continue;
  for(int omit=-1;omit<N;omit++){if(e0&&omit<0)continue;if(omit>=0&&(used0>>omit&1))continue;
   S bad1;if(omit>=0)bad1.set((a+BL[omit])%p);S good1=row^bad1;
   if((bad1&B0).any()||(good1&bad0).any())continue;
   S z=B0|good1,forbidden=bad0|bad1;if(pop(z)>q.x)continue;
   anchorCount=2;anchorRows[0]=0;anchorRows[1]=a;anchorUsed=used0|(omit>=0?1<<omit:0);nAnchors++;
   fixedsearch(B,z,forbidden,q,lowE);
  }
 }
 anchorCount=anchorUsed=0;
}
''' +s[end:]
s=s.replace('freeNodes=nTransfer=0','freeNodes=nTransfer=nAnchors=0')
s=s.replace('<<" searches="<<nSearch','<<" anchors="<<nAnchors<<" searches="<<nSearch')
Path('wide14b.cpp').write_text(s)
